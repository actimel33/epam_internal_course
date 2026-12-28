variable "allowed_ip_range" {
  description = " a list of IP ranges allowed to access the infrastructure"
  type        = list(string)
}

variable "tag_name" {
  description = "Project tag name"
  type        = string
}
