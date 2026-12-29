data "aws_vpc" "vpc" {
  filter {
    name   = var.tag_name_filter
    values = [var.vpc_name]
  }
}

data "aws_subnet" "subnet" {
  vpc_id = data.aws_vpc.vpc.id

  filter {
    name   = var.tag_name_filter
    values = [var.public_subnet_name]
  }
}

data "aws_security_group" "sg" {
  vpc_id = data.aws_vpc.vpc.id

  filter {
    name   = var.tag_name_filter
    values = [var.security_group_name]
  }
}

data "aws_ami" "ami" {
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
