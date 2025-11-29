# CS-GY 9223: Cloud Security - Final Project

## Prerequisites

* AWS CLI installed and configured with valid credentials.
* Terraform CLI installed.
* Terraformer CLI installed.
* AWS account with permissions to create Budget resources.

# AWS Budget Example with Terraform
* `aws-budgets.tf`: Defines AWS provider, static budget resources, and dynamic budgets created through `for_each`.

## Setup

1. Validate AWS CLI:
   * `aws --version`.
2. Validate Terraform installation:
   * `terraform --version`.
3. Validate Terraformer installation:
   * `terraformer --version`.
4. Initialize the working directory (downloads the required provider plugins, sets up the backend if one is defined, verifies configuration structure, and creates the local metadata Terraform uses for subsequent commands):
   * `terraform init`.

## Usage - Terraform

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


## Usage - Terraformer

1. Review the supported AWS Terraform resources that can be generated using Terraformer
   * https://github.com/GoogleCloudPlatform/terraformer/blob/master/docs/aws.md
2. Or, use `terraformer import aws list` to find the supported resources.   
3. Run the following command to generate Terraform files
   * `terraformer import aws --resources=<resource ID>`
4. Examples:
   * `terraformer import aws --resources=iam`
   * `terraformer import aws --resources=ec2_instance`
   * `terraformer import aws --resources=vpc,subnet`
   * `terraformer import aws --resources=cloudfront`
   * `terraformer import aws --resources=sg`
   * `terraformer import aws --resources='*'`