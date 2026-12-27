variable "vpc_name" {
  description = "Value of the Name tag for the VPC"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "enable_dns_support" {
  description = "Enable DNS support in the VPC"
  type        = bool
}

variable "enable_dns_hostnames" {
  description = "Enable DNS hostnames in the VPC"
  type        = bool
}

variable "internet_gw_name" {
  description = "Value of the Name tag for the Internet Gateway"
  type        = string
}

variable "route_table_name" {
  description = "Value of the Name tag for the public route table"
  type        = string
}

variable "subnets" {
  description = "List of subnets to create inside the VPC"
  type = list(object({
    name              = string
    cidr_block        = string
    availability_zone = string
    public            = optional(bool, false)
  }))
}
