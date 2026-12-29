aws_region          = "eu-west-1"
project_id          = "cmtr-sdlada1n"
public_subnet_name  = "cmtr-sdlada1n-public-subnet-1"
security_group_name = "cmtr-sdlada1n-sg"
vpc_name            = "cmtr-sdlada1n-vpc"
tag_name_filter     = "tag:Name"

ami_name_filter           = "name"
ami_name_pattern          = "al2023-ami-2023.*-x86_64"
ami_virtualization_filter = "virtualization-type"
ami_virtualization_type   = "hvm"

ec2_name = "cmtr-sdlada1n-instance"
ec2_type = "t3.micro"
