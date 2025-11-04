output "vpc_id" {
  description = "ID of the VPC"
  value       = module.docker_vpc_app.vpc_id
}

output "instance_public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = module.docker_vpc_app.instance_public_ip
}

output "application_url" {
  description = "URL to access the application"
  value       = module.docker_vpc_app.application_url
}