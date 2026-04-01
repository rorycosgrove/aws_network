terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
 
  backend "s3" {
    bucket = "tfstate-117249343700"
    key    = "aws_network/terraform.tfstate"
    region = "eu-west-1"
  }
}

provider "aws" {
  default_tags {
    tags = {
      "managed_by" = "terraform"
    }
  }
}
