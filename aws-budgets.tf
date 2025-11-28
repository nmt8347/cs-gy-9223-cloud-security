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

# Single AWS budget resource for $40 monthly limit
resource "aws_budgets_budget" "basic_40_USD" {
  name         = "Monthly Cost - $40"  # Name of the budget
  budget_type  = "COST"                # Budget type: COST, USAGE, etc.
  limit_amount = "40"                   # Budget limit in USD
  limit_unit   = "USD"                  # Currency
  time_unit    = "MONTHLY"              # Budget interval
}

# Single AWS budget resource for $50 monthly limit
resource "aws_budgets_budget" "basic_50_USD" {
  name         = "Monthly Cost - $50"
  budget_type  = "COST"
  limit_amount = "50"                   # Likely a copy-paste error; should be 50
  limit_unit   = "USD"
  time_unit    = "MONTHLY"
}

# Local variable defining a map of budget amounts
locals {
  budget_amounts = {
    "60" = 60
    "70" = 70
    "80" = 80
  }
}

# AWS budgets created dynamically using for_each over the local map
resource "aws_budgets_budget" "basic" {
  for_each = local.budget_amounts       # Iterate over each key/value pair

  name         = "Monthly Cost - ${each.value}"  # Budget name with current value
  budget_type  = "COST"                           # Type of budget
  limit_amount = each.value                        # Use the value from the map
  limit_unit   = "USD"                             # Currency
  time_unit    = "MONTHLY"                         # Budget interval
}