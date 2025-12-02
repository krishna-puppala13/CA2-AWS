output "web_url" {
  description = "URL of the web server"
  value       = "http://${aws_instance.web.public_dns}"
}

output "web_sg_id" {
  description = "Security group ID of the web server"
  value       = aws_security_group.web_sg.id
}
