# AWS Network Terraform (Prod Workspace Only)

This Terraform stack manages only AWS network components:
- VPC
- Private subnets
- Private route table and associations
- Route53 private hosted zone

Region layout:
- `eu-west-1`: dedicated VPC and private subnets
- `eu-west-2`: dedicated VPC and private subnets
- One shared private Route53 hosted zone associated with both VPCs

Implementation modules:
- `modules/vpc`: VPC, private subnets, and private route table associations
- `modules/r53`: private Route53 hosted zone associated with one or more VPCs

## Workspace Strategy

This stack is intentionally restricted to the `prod` Terraform workspace.

If any other workspace is selected, Terraform plan/apply fails with a validation error.

## Usage

```bash
cd iac/terraform/aws
terraform init
terraform workspace list
terraform workspace new prod
terraform workspace select prod
terraform plan -var-file=terraform.tfvars
terraform apply -var-file=terraform.tfvars
```

If `prod` already exists, skip `terraform workspace new prod` and run `terraform workspace select prod`.

## Inputs

Use `terraform.tfvars.example` as a starting point.

```bash
copy terraform.tfvars.example terraform.tfvars
```
