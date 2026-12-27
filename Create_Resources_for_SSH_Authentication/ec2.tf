provider "aws" {
  region = "eu-west-1"
}

data "aws_vpc" "existing" {
  filter {
    name   = "tag:Name"
    values = ["cmtr-sdlada1n-vpc"]
  }
}

data "aws_subnets" "public" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.existing.id]
  }

  filter {
    name   = "map-public-ip-on-launch"
    values = ["true"]
  }
}

data "aws_subnet" "selected" {
  id = data.aws_subnets.public.ids[0]
}

data "aws_security_group" "existing" {
  vpc_id = data.aws_vpc.existing.id

  filter {
    name   = "group-name"
    values = ["cmtr-sdlada1n-sg"]
  }
}

data "aws_ami" "al2023" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_instance" "cmtr-sdlada1n-ec2" {
  ami                         = data.aws_ami.al2023.id
  instance_type               = "t3.micro"
  key_name                    = aws_key_pair.cmtr-sdlada1n-keypair.key_name
  subnet_id                   = data.aws_subnet.selected.id
  vpc_security_group_ids      = [data.aws_security_group.existing.id]
  associate_public_ip_address = true

  tags = {
    Name    = "cmtr-sdlada1n-ec2"
    Project = "epam-tf-lab"
    ID      = "cmtr-sdlada1n"
  }
}
