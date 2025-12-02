output "vpc_id" {
  value       = module.network.vpc_id
  description = "VPC ID from the network module"
}

output "public_subnet_id" {
  value       = module.network.public_subnet_id
  description = "Public subnet ID (AZ1)"
}

output "private_subnet_az1_id" {
  value       = module.network.private_subnet_az1_id
  description = "Private subnet in AZ1"
}

output "private_subnet_az2_id" {
  value       = module.network.private_subnet_az2_id
  description = "Private subnet in AZ2"
}

output "web_url" {
  value       = module.application.web_url
  description = "Public URL of the web server"
}

output "web_sg_id" {
  value       = module.application.web_sg_id
  description = "Security group ID of the web server"
}

output "db_endpoint" {
  value       = module.database.db_endpoint
  description = "RDS database endpoint"
}
