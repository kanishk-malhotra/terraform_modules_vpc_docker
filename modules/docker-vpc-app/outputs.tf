output "vpc_id" {
  description = "ID of the VPC"
  value       = aws_vpc.main.id
}

output "public_subnet_id" {
  description = "ID of the public subnet"
  value       = aws_subnet.public.id
}

output "instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.docker_instance.id
}

output "instance_public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = aws_eip.docker_eip.public_ip
}

output "instance_public_dns" {
  description = "Public DNS of the EC2 instance"
  value       = aws_instance.docker_instance.public_dns
}

output "application_url" {
  description = "URL to access the application"
  value       = "http://${aws_eip.docker_eip.public_ip}:${var.app_port}"
}

output "security_group_id" {
  description = "ID of the security group"
  value       = aws_security_group.docker_sg.id
}