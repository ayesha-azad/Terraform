output "vpc-id" {
  description = "The ID of the VPC created by the module"
  value       = module.my-vpc.vpc-id
}

output "vpc-cidr" {
  description = "The CIDR block of the VPC"
  value       = module.my-vpc.vpc-cidr
}

output "public-subnets" {
  description = "Map of public subnets created by the VPC module"
  value       = module.my-vpc.public-subnet
}

output "private-subnets" {
  description = "Map of private subnets created by the VPC module"
  value       = module.my-vpc.private-subnet
}

output "internet-gateway-id" {
  description = "The ID of the Internet Gateway (if public subnets exist)"
  value       = module.my-vpc.internet-gateway-id
}

output "route-table-id" {
  description = "The ID of the route table for public subnets (if public subnets exist)"
  value       = module.my-vpc.route-table-id
}
