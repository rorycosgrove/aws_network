locals {
  environment = terraform.workspace
  deployment_regions = ["eu-west-1", "eu-west-2"]

  common_tags = merge(
    {
      Project     = var.project_name
      Environment = terraform.workspace
      ManagedBy   = "Terraform"
    },
    var.tags
  )
}

check "only_prod_workspace" {
  assert {
    condition     = terraform.workspace == "prod"
    error_message = "Only the 'prod' workspace is supported in this stack. Run 'terraform workspace select prod' before plan/apply."
  }
}

module "vpc_eu_west_1" {
  source = "./modules/vpc"

  project_name         = var.project_name
  environment          = local.environment
  vpc_cidr             = var.eu_west_1_vpc_cidr
  private_subnet_cidrs = var.eu_west_1_private_subnet_cidrs
  tags                 = merge(local.common_tags, { Region = "eu-west-1" })
}

module "r53" {
  source = "./modules/r53"

  project_name              = var.project_name
  environment               = local.environment
  route53_private_zone_name = var.route53_private_zone_name
  vpc_associations = [
    {
      vpc_id     = module.vpc_eu_west_1.vpc_id
      vpc_region = "eu-west-1"
    }
  ]
  tags = local.common_tags
}

