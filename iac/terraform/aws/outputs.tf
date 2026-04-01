output "vpc_ids" {
  description = "VPC IDs by region for prod network"
  value = {
    eu-west-1 = module.vpc_eu_west_1.vpc_id
  }
}

output "private_subnet_ids" {
  description = "Private subnet IDs by region for prod network"
  value = {
    eu-west-1 = module.vpc_eu_west_1.private_subnet_ids
  }
}

output "private_hosted_zone_id" {
  description = "Route53 private hosted zone ID"
  value       = module.r53.private_hosted_zone_id
}

output "private_hosted_zone_name_servers" {
  description = "Route53 hosted zone name servers"
  value       = module.r53.private_hosted_zone_name_servers
}
