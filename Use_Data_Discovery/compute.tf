resource "aws_instance" "ec2" {
  ami                         = data.aws_ami.ami.id
  instance_type               = var.ec2_type
  subnet_id                   = data.aws_subnet.subnet.id
  vpc_security_group_ids      = [data.aws_security_group.sg.id]
  associate_public_ip_address = true

  tags = {
    Name    = var.ec2_name
    Project = var.project_id
  }
}
