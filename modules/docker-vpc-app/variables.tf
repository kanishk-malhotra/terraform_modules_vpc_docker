variable "project_name" {
  description = "Name of the project"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "key_name" {
  description = "Name of the EC2 key pair"
  type        = string
  default     = null
}

variable "docker_image" {
  description = "Docker Hub base image to use"
  type        = string
  default     = "nginx:alpine"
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