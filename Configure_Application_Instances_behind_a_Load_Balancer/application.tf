data "aws_vpc" "default" {
  filter {
    name   = var.vpc_name_filter
    values = [var.vpc_key_filter]
  }
}

data "aws_subnets" "public" {
  filter {
    name   = var.subnet_vpc_filter
    values = [data.aws_vpc.default.id]
  }

  filter {
    name   = var.subnet_cidr_filter
    values = var.public_subnet_cidrs
  }
}

data "aws_ami" "al2023" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = var.ami_name_filter
    values = [var.ami_name_pattern]
  }

  filter {
    name   = var.ami_virtualization_filter
    values = [var.ami_virtualization_type]
  }
}

data "aws_security_group" "ec2_sg" {
  name   = var.ec2_security_group_name
  vpc_id = data.aws_vpc.default.id
}

data "aws_security_group" "http_sg" {
  name   = var.http_security_group_name
  vpc_id = data.aws_vpc.default.id
}

resource "aws_launch_template" "launch_template" {
  name          = var.launch_template_name
  description   = "Launch template cmtr-sdlada1n-template"
  image_id      = data.aws_ami.al2023.id
  instance_type = var.ec2_type
  key_name      = var.key_name

  network_interfaces {
    delete_on_termination       = true
    associate_public_ip_address = true
    security_groups = [
      data.aws_security_group.ec2_sg.id,
      data.aws_security_group.http_sg.id,
    ]
  }

  iam_instance_profile {
    name = var.iam_ec2_profile
  }

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "optional"
  }

  user_data = base64encode(<<-EOF
    #!/bin/bash
    dnf update -y
    dnf install -y httpd jq

    systemctl enable --now httpd

    TOKEN=$(curl -sS -X PUT "http://169.254.169.254/latest/api/token" \
      -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")

    INSTANCE_ID=$(curl -sS -H "X-aws-ec2-metadata-token: $TOKEN" \
      "http://169.254.169.254/latest/meta-data/instance-id")

    PRIVATE_IP=$(curl -sS -H "X-aws-ec2-metadata-token: $TOKEN" \
      "http://169.254.169.254/latest/meta-data/local-ipv4")

    echo "This message was generated on instance $INSTANCE_ID with the following IP: $PRIVATE_IP" > /var/www/html/index.html
  EOF
  )

  tags = var.required_tags
}

resource "aws_autoscaling_group" "as_group" {
  name                = var.asg_name
  desired_capacity    = 2
  min_size            = 1
  max_size            = 2
  vpc_zone_identifier = data.aws_subnets.public.ids

  launch_template {
    id      = aws_launch_template.launch_template.id
    version = "$Latest"
  }

  lifecycle {
    ignore_changes = [
      load_balancers,
      target_group_arns,
    ]
  }

  tag {
    key                 = "Terraform"
    value               = true
    propagate_at_launch = true
  }

  tag {
    key                 = "Project"
    value               = "cmtr-sdlada1n"
    propagate_at_launch = true
  }
}

data "aws_security_group" "lb_sg" {
  name   = var.aws_lb_security_group_name
  vpc_id = data.aws_vpc.default.id
}

resource "aws_lb" "alb" {
  name               = var.alb_name
  internal           = false
  load_balancer_type = "application"
  security_groups    = [data.aws_security_group.lb_sg.id]
  subnets            = data.aws_subnets.public.ids

  tags = var.required_tags
}

resource "aws_lb_target_group" "target_group" {
  name        = var.aws_lb_target_group_name
  port        = 80
  protocol    = "HTTP"
  target_type = "instance"
  vpc_id      = data.aws_vpc.default.id

  tags = var.required_tags
}

resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.alb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.target_group.arn
  }

  tags = var.required_tags
}

resource "aws_autoscaling_attachment" "attachment" {
  autoscaling_group_name = aws_autoscaling_group.as_group.id
  lb_target_group_arn    = aws_lb_target_group.target_group.arn
}
