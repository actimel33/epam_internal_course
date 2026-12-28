state_bucket = "cmtr-sdlada1n-tf-state-1798475931"
aws_region   = "eu-west-1"
project_id   = "cmtr-sdlada1n"
state_key    = "infra.tfstate"

ec2_type = "t3.micro"
ec2_tags = {
  Terraform = "true"
  Project   = "cmtr-sdlada1n"
}

ami_name_filter           = "name"
ami_name_pattern          = "al2023-ami-2023.*-x86_64"
ami_virtualization_filter = "virtualization-type"
ami_virtualization_type   = "hvm"

