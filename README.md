# CS-GY 9223: Cloud Security - Final Project

## Prerequisites

* AWS CLI installed and configured with valid credentials.
* Terraform CLI installed.
* AWS account with permissions to create Budget resources.

# AWS Budget Example with Terraform
* `aws-budgets.tf`: Defines AWS provider, static budget resources, and dynamic budgets created through `for_each`.

## Setup

1. Validate AWS CLI:
   * `aws --version`.
2. Validate Terraform installation:
   * `terraform --version`.
3. Initialize the working directory (downloads the required provider plugins, sets up the backend if one is defined, verifies configuration structure, and creates the local metadata Terraform uses for subsequent commands):
   * `terraform init`.

## Usage

1. Review `aws-budgets.tf` to understand static budget resources and the dynamic `for_each` section.
2. Modify values in the `locals` block to adjust dynamic budget creation.
3. Run formatting and validation:
   * `terraform fmt`
   * `terraform validate`
4. Review planned actions:
   * `terraform plan`.
5. Apply infrastructure:
   * `terraform apply`.
6. Remove created resources:
   * `terraform destroy`.
