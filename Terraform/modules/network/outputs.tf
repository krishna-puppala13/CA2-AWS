output "vpc_id" {
  description = "ID of the VPC"
  value       = aws_vpc.main.id
}

output "public_subnet_id" {
  description = "Public subnet AZ1"
  value       = aws_subnet.public_az1.id
}

output "private_subnet_az1_id" {
  description = "Private subnet AZ1"
  value       = aws_subnet.private_az1.id
}

output "private_subnet_az2_id" {
  description = "Private subnet AZ2"
  value       = aws_subnet.private_az2.id
}
