terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
        source = "hashicorp/aws"
        version = ">= 5.0"
    }
  }
}

module "vpc" {
    source = "./vpc.tf"
}

module "eks" {
    source = "./eks-cluster.tf"
}

module "rds" {
    source = "./rds.tf"
}
