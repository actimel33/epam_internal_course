state_bucket = "cmtr-sdlada1n-tf-state-1798475931"
aws_region   = "eu-west-1"
project_id   = "cmtr-sdlada1n"
state_key    = "infra.tfstate"

ec2_type = "t3.micro"
ec2_tags = {
  Terraform = "true"
  Project   = "cmtr-sdlada1n"
}

ami_filters = [
  {
    filter_name   = "name"
    filter_values = ["al2023-ami-2023.*-x86_64"]
  },
  {
    filter_name   = "virtualization-type"
    filter_values = ["hvm"]
  }
]

