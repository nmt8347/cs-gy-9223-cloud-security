# Terraform configuration block defining required providers and versions
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"   # Source of the AWS provider
      version = "~> 5.0"          # Require version 5.x of the AWS provider
    }
  }
}

# AWS provider configuration specifying the region
provider "aws" {
  region = "us-east-1"           # AWS region to create resources in
}