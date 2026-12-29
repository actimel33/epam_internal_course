variable "ec2_type" {
  description = "Instance Type"
  default     = "t3.micro"
  type        = string
}

variable "required_tags" {
  description = "Required resources tags"
  type        = map(string)
}

variable "launch_template_name" {
  description = "Launch Template name"
  type        = string
}

variable "key_name" {
  description = "Key pair name"
  type        = string
}

variable "iam_ec2_profile" {
  description = "IAM instance profile"
  type        = string
}

variable "asg_name" {
  description = "Auto Scaling Group that uses the Launch Template"
  type        = string
}
variable "alb_name" {
  description = "Application Load Balancer name"
  type        = string
}
variable "aws_lb_target_group_name" {
  description = "Application Load Balancer target group name"
  type        = string
}
variable "aws_lb_security_group_name" {
  description = "Application Load Balancer security group name"
  type        = string
}

variable "ec2_security_group_name" {
  description = "EC2 instances SSH security group name"
  type        = string
}

variable "http_security_group_name" {
  description = "EC2 instances HTTP security group name"
  type        = string
}

variable "vpc_name_filter" {
  description = "VPC filter key for name lookups"
  type        = string
}
variable "vpc_key_filter" {
  description = "VPC filter key for name lookups"
  type        = string
}

variable "subnet_vpc_filter" {
  description = "Subnet filter key for VPC ID lookups"
  type        = string
}

variable "subnet_cidr_filter" {
  description = "Subnet filter key for CIDR block lookups"
  type        = string
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks of the public subnets for the ALB and the ASG"
  type        = list(string)
}

variable "ami_name_filter" {
  description = "AMI filter key for name lookups"
  type        = string
}

variable "ami_name_pattern" {
  description = "AMI name pattern to search for"
  type        = string
}

variable "ami_virtualization_filter" {
  description = "AMI filter key for virtualization type lookups"
  type        = string
}

variable "ami_virtualization_type" {
  description = "AMI virtualization type"
  type        = string
}
