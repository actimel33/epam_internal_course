data "aws_vpc" "default" {
  default = true
}

data "aws_subnets" "default" {
  filter {
    name   = var.vpc_name_filter
    values = [data.aws_vpc.default.id]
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

resource "aws_launch_template" "launch_template" {
  name          = var.launch_template_name
  description   = "Launch template cmtr-sdlada1n-template"
  image_id      = data.aws_ami.al2023.id
  instance_type = var.ec2_type

  security_group_names = ["cmtr-sdlada1n-ec2_sg", "cmtr-sdlada1n-http_sg"]
  key_name             = var.key_name

  network_interfaces {
    delete_on_termination = true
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

    TOKEN=$(curl -sS -X PUT "http://169.254.169" \
      -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")

    INSTANCE_ID=$(curl -sS -H "X-aws-ec2-metadata-token: $TOKEN" \
      "http://169.254.169")

    PRIVATE_IP=$(curl -sS -H "X-aws-ec2-metadata-token: $TOKEN" \
      "http://169.254.169")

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
  vpc_zone_identifier = data.aws_subnets.default.ids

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
  name   = "cmtr-sdlada1n-sglb"
  vpc_id = data.aws_vpc.default.id
}

resource "aws_lb" "alb" {
  name               = var.alb_name
  internal           = false
  load_balancer_type = "application"
  security_groups    = [data.aws_security_group.lb_sg.id]
  subnets            = data.aws_subnets.default.ids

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
}

resource "aws_autoscaling_attachment" "attachment" {
  autoscaling_group_name = aws_autoscaling_group.as_group.id
  lb_target_group_arn    = aws_lb_target_group.target_group.arn
}
