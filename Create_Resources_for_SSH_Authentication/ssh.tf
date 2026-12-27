resource "aws_key_pair" "ssh_key" {
  key_name   = "cmtr-sdlada1n-keypair"
  public_key = var.ssh_key

  tags = {
    Project = "epam-tf-lab"
    ID      = "cmtr-sdlada1n"
  }
}
