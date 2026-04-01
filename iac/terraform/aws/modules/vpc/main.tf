terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
    }
  }
}

data "aws_availability_zones" "available" {
  state = "available"
}

check "subnet_count_fits_az_count" {
  assert {
    condition     = length(var.private_subnet_cidrs) <= length(data.aws_availability_zones.available.names)
    error_message = "The number of private subnets cannot exceed the number of available AZs in the selected region."
  }
}

locals {
  selected_azs = slice(data.aws_availability_zones.available.names, 0, length(var.private_subnet_cidrs))
  name_prefix  = "${var.project_name}-${var.environment}"

  # Stable keys avoid unnecessary subnet replacement when list ordering changes.
  private_subnets = {
    for idx, cidr in var.private_subnet_cidrs : format("%02d", idx + 1) => {
      cidr = cidr
      az   = local.selected_azs[idx]
    }
  }
}

resource "aws_vpc" "this" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = merge(
    var.tags,
    {
      Name = "${local.name_prefix}-vpc"
    }
  )
}

resource "aws_subnet" "private" {
  for_each = local.private_subnets

  vpc_id                  = aws_vpc.this.id
  cidr_block              = each.value.cidr
  availability_zone       = each.value.az
  map_public_ip_on_launch = false

  tags = merge(
    var.tags,
    {
      Name = "${local.name_prefix}-private-${each.key}"
      Tier = "private"
    }
  )
}

resource "aws_route_table" "private" {
  vpc_id = aws_vpc.this.id

  tags = merge(
    var.tags,
    {
      Name = "${local.name_prefix}-private-rt"
      Tier = "private"
    }
  )
}

resource "aws_route_table_association" "private" {
  for_each = aws_subnet.private

  subnet_id      = each.value.id
  route_table_id = aws_route_table.private.id
}
