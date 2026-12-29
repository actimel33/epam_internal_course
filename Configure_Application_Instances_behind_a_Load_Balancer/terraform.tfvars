ec2_type = "t3.micro"
required_tags = {
  Terraform = "true"
  Project   = "cmtr-sdlada1n"
}
launch_template_name     = "cmtr-sdlada1n-template"
key_name                 = "cmtr-sdlada1n-keypair"
iam_ec2_profile          = "cmtr-sdlada1n-instance_profile"
asg_name                 = "cmtr-sdlada1n-asg"
alb_name                 = "cmtr-sdlada1n-loadbalancer"
aws_lb_target_group_name = "alb-target-group"

vpc_name_filter           = "name"
ami_name_filter           = "name"
ami_name_pattern          = "al2023-ami-2023.*-x86_64"
ami_virtualization_filter = "virtualization-type"
ami_virtualization_type   = "hvm"

