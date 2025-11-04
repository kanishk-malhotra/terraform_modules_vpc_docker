terraform {
  required_version = ">= 1.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

module "docker_vpc_app" {
  source = "./modules/docker-vpc-app"

  project_name     = var.project_name
  environment      = var.environment
  vpc_cidr         = var.vpc_cidr
  instance_type    = var.instance_type
  key_name         = var.key_name
  docker_image     = var.docker_image
  app_port         = var.app_port
  static_files_url = var.static_files_url
}