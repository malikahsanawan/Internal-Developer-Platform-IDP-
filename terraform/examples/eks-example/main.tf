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

module "eks" {
  source = "../../modules/eks"

  cluster_name      = var.cluster_name
  kubernetes_version = var.kubernetes_version
  subnet_ids        = var.subnet_ids
  node_desired_size = var.node_desired_size
  node_max_size     = var.node_max_size
  node_min_size     = var.node_min_size
  instance_types    = var.instance_types

  tags = {
    Environment = "development"
    ManagedBy   = "Terraform"
  }
}

