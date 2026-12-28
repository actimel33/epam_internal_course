data "aws_vpc" "selected" {
  filter {
    name   = var.tag_name_filter
    values = [var.vpc_name]
  }
}

resource "aws_security_group" "ssh_sg" {
  name        = var.ssh_sg_name
  description = "Allow SSH access from allowed IP ranges"
  vpc_id      = data.aws_vpc.selected.id

  dynamic "ingress" {
    for_each = toset(var.allowed_ip_range)

    content {
      description = "SSH from ${ingress.value}"
      from_port   = 22
      to_port     = 22
      protocol    = "tcp"
      cidr_blocks = [ingress.value]
    }
  }

  dynamic "ingress" {
    for_each = toset(var.allowed_ip_range)

    content {
      description = "ICMP from ${ingress.value}"
      from_port   = -1
      to_port     = -1
      protocol    = "icmp"
      cidr_blocks = [ingress.value]
    }
  }

  tags = {
    Project = var.project_prefix
  }
}

resource "aws_security_group" "public_http_sg" {
  name        = var.public_http_sg_name
  description = "Allow HTTP and ICMP access from allowed IP ranges"
  vpc_id      = data.aws_vpc.selected.id

  dynamic "ingress" {
    for_each = toset(var.allowed_ip_range)

    content {
      description = "HTTP from ${ingress.value}"
      from_port   = 80
      to_port     = 80
      protocol    = "tcp"
      cidr_blocks = [ingress.value]
    }
  }

  dynamic "ingress" {
    for_each = toset(var.allowed_ip_range)

    content {
      description = "ICMP from ${ingress.value}"
      from_port   = -1
      to_port     = -1
      protocol    = "icmp"
      cidr_blocks = [ingress.value]
    }
  }

  tags = {
    Project = var.project_prefix
  }
}

resource "aws_security_group" "private_http_sg" {
  name        = var.private_http_sg_name
  description = "Allow HTTP and ICMP access from public_http_sg"
  vpc_id      = data.aws_vpc.selected.id

  tags = {
    Project = var.project_prefix
  }
}

resource "aws_security_group_rule" "private_http_from_public_sg" {
  type                     = "ingress"
  description              = "HTTP 8080 from public_http_sg"
  from_port                = 8080
  to_port                  = 8080
  protocol                 = "tcp"
  security_group_id        = aws_security_group.private_http_sg.id
  source_security_group_id = aws_security_group.public_http_sg.id
}

resource "aws_security_group_rule" "private_icmp_from_public_sg" {
  type                     = "ingress"
  description              = "ICMP from public_http_sg"
  from_port                = -1
  to_port                  = -1
  protocol                 = "icmp"
  security_group_id        = aws_security_group.private_http_sg.id
  source_security_group_id = aws_security_group.public_http_sg.id
}


data "aws_instance" "public" {
  filter {
    name   = var.tag_name_filter
    values = [var.public_ec2_name]
  }

  filter {
    name   = var.instance_state_name
    values = ["running", "stopped"]
  }
}

resource "aws_network_interface_sg_attachment" "ssh_to_pub_ec2_attachment" {
  security_group_id    = aws_security_group.ssh_sg.id
  network_interface_id = data.aws_instance.public.network_interface_id
}

resource "aws_network_interface_sg_attachment" "http_to_pub_ec2_attachment" {
  security_group_id    = aws_security_group.public_http_sg.id
  network_interface_id = data.aws_instance.public.network_interface_id
}

data "aws_instance" "private" {
  filter {
    name   = var.tag_name_filter
    values = [var.private_ec2_name]
  }

  filter {
    name   = var.instance_state_name
    values = ["running", "stopped"]
  }
}

resource "aws_network_interface_sg_attachment" "ssh_to_priv_ec2_attachment" {
  security_group_id    = aws_security_group.ssh_sg.id
  network_interface_id = data.aws_instance.private.network_interface_id
}

resource "aws_network_interface_sg_attachment" "http_to_priv_ec2_attachment" {
  security_group_id    = aws_security_group.private_http_sg.id
  network_interface_id = data.aws_instance.private.network_interface_id
}
