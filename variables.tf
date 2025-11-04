variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Name of the project"
  type        = string
  default     = "docker-vpc-app"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "Name of the EC2 key pair (optional)"
  type        = string
  default     = null
}

variable "docker_image" {
  description = "Docker Hub base image to use"
  type        = string
  default     = "kanishk07051992/icecream:latest"
}

variable "app_port" {
  description = "Port the application runs on"
  type        = number
  default     = 80
}

variable "static_files_url" {
  description = "URL to download static files (ZIP, TAR, or Git repository)"
  type        = string
  default     = ""
}