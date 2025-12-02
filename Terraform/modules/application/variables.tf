variable "vpc_id" {
  description = "VPC ID where the web server will be created"
  type        = string
}

variable "public_subnet_id" {
  description = "Public subnet ID for the web server EC2 instance"
  type        = string
}
