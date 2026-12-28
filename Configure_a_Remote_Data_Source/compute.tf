data "aws_ami" "al2023" {
  most_recent = true
  owners      = ["amazon"]

  dynamic "filter" {
    for_each = var.ami_filters

    content {
      name   = filter.value.filter_name
      values = filter.value.filter_values
    }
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
