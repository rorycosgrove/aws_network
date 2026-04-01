variable "project_name" {
  description = "Project name prefix used for tags and names"
  type        = string
}

variable "environment" {
  description = "Environment name (expected: prod)"
  type        = string
}

variable "route53_private_zone_name" {
  description = "Name of Route53 private hosted zone"
  type        = string
}

variable "vpc_associations" {
  description = "VPC associations for the private hosted zone across regions"
  type = list(object({
    vpc_id     = string
    vpc_region = string
  }))

  validation {
    condition     = length(var.vpc_associations) > 0
    error_message = "At least one VPC association must be provided."
  }
}

variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
  default     = {}
}
