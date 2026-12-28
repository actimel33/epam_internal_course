output "vpc_id" {
  description = "ID of the VPC"
  type        = string
  value       = aws_vpc.main.id
}

output "vpc_cidr" {
  description = "CIDR block of the VPC"
  type        = string
  value       = aws_vpc.main.cidr_block
}

output "public_subnet_ids" {
  description = "IDs of all public subnets"
  type        = set(string)
  value       = [for subnet in aws_subnet.subnet : subnet.id]
}

output "public_subnet_cidr_block" {
  description = "CIDR blocks of all public subnets of all public subnets"
  type        = set(string)
  value       = [for subnet in aws_subnet.subnet : subnet.cidr_block]
}

output "public_subnet_availability_zone" {
  description = "Availability Zones of all public subnets"
  type        = set(string)
  value       = [for subnet in aws_subnet.subnet : subnet.availability_zone]
}

output "internet_gateway_id" {
  description = "ID of the Internet Gateway"
  type        = string
  value       = aws_internet_gateway.main.id
}

output "routing_table_id" {
  description = " ID of the route table"
  type        = string
  value       = aws_route_table.public.id
}
