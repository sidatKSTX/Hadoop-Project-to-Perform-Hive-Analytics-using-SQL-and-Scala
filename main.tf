terraform {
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

data "aws_caller_identity" "current" {}

locals {
  iam_user_name = split("/", data.aws_caller_identity.current.arn)[1]
}

module "networking" {
  source = "./modules/networking"
  
  vpc_cidr             = var.vpc_cidr
  public_subnet_cidr   = var.public_subnet_cidr
  availability_zone    = var.availability_zone
  project_name         = var.project_name
  created_by           = local.iam_user_name
}

module "security" {
  source = "./modules/security"
  
  vpc_id       = module.networking.vpc_id
  project_name = var.project_name
  created_by   = local.iam_user_name
}

module "compute" {
  source = "./modules/compute"
  
  ami_id                 = var.ami_id
  instance_type          = var.instance_type
  key_name              = var.key_name
  subnet_id             = module.networking.public_subnet_id
  security_group_ids    = [module.security.security_group_id]
  root_volume_size      = var.root_volume_size
  project_name          = var.project_name
  created_by            = local.iam_user_name
}