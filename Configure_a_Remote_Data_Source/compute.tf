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

resource "aws_instance" "ec2" {
  ami           = data.aws_ami.al2023.id
  instance_type = var.ec2_type

  subnet_id                   = data.terraform_remote_state.base_infra.outputs.public_subnet_id
  vpc_security_group_ids      = [data.terraform_remote_state.base_infra.outputs.security_group_id]
  associate_public_ip_address = true
  tags                        = var.ec2_tags
}
