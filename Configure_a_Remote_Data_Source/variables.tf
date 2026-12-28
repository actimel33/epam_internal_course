variable "aws_region" {
  type        = string
  description = "AWS region for the resources"
}

variable "project_id" {
  type        = string
  description = "project identifier used for tagging"
}

variable "state_bucket" {
  type        = string
  description = "S3 bucket name that stores the remote state"
}

variable "state_key" {
  type        = string
  description = "S3 key path to the remote state file"
}

variable "ec2_type" {
  description = "Instance Type"
  default     = "t3.micro"
  type        = string
}

variable "ec2_tags" {
  description = "Required EC2 tags"
  type        = map(string)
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
