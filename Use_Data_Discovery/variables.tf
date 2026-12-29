variable "aws_region" {
  description = "the AWS region where resources are located"
  type        = string
}

variable "project_id" {
  description = "the project identifier used for tagging"
  type        = string
}

variable "vpc_name" {
  description = "the name of the VPC to discover"
  type        = string
}

variable "public_subnet_name" {
  description = "the name of the public subnet to discover"
  type        = string
}

variable "security_group_name" {
  description = "the name of the security group to discover"
  type        = string
}

variable "tag_name_filter" {
  description = "Filter key for Name tag lookups"
  type        = string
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
