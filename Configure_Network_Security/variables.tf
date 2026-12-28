variable "allowed_ip_range" {
  description = " a list of IP ranges allowed to access the infrastructure"
  type        = list(string)
}

variable "project_prefix" {
  description = "Prefix used to name project resources"
  type        = string
}

variable "ssh_sg_name" {
  description = "Name of the SSH security group"
  type        = string
}

variable "public_http_sg_name" {
  description = "Name of the public HTTP security group"
  type        = string
}
variable "private_http_sg_name" {
  description = "Name of theprivate HTTP security group"
  type        = string
}

variable "tag_name_filter" {
  description = "EC2 filter key for Name tag lookups"
  type        = string
}

variable "instance_state_filter" {
  description = "EC2 filter key for instance state lookups"
  type        = string
}
variable "public_ec2_name" {
  description = "Public EC2 name"
  type        = string
}
variable "private_ec2_name" {
  description = "Private EC2 name"
  type        = string
}
variable "instance_state_name" {
  description = "EC2 state name"
  type        = string
}
variable "vpc_name" {
  description = "VPC name"
  type        = string
}
