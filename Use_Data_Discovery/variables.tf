
variable "aws_region" {
  description = "the AWS region where resources are located"
}
variable "project_id" {
  description = "the project identifier used for tagging"
}
variable "vpc_name" {
  description = "the name of the VPC to discover"
}
variable "public_subnet_name" {
  description = "the name of the public subnet to discover"
}
variable "security_group_name" {
  description = "the name of the security group to discover"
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
variable "ec2_name" {
  description = "Name for EC2"
  type        = string
}
variable "ec2_type" {
  description = "Type for EC2"
  type        = string
}

