variable "project_name" {
  description = "Project name prefix used for tags and resource naming"
  type        = string
  default     = "aws-network"
}

variable "eu_west_1_vpc_cidr" {
  description = "CIDR block for the eu-west-1 VPC"
  type        = string
  default     = "10.20.0.0/16"
}

variable "eu_west_1_private_subnet_cidrs" {
  description = "Private subnet CIDR blocks for prod in eu-west-1"
  type        = list(string)
  default     = ["10.20.1.0/24", "10.20.2.0/24"]
}

variable "route53_private_zone_name" {
  description = "Route53 private hosted zone name associated with the regional VPCs"
  type        = string
  default     = "prod.internal"
}

variable "tags" {
  description = "Additional tags to apply to all resources"
  type        = map(string)
  default     = {}
}
