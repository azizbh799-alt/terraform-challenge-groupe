terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
    }
  }

  backend "s3" {
    bucket       = "tfstate-aziz-groupe-2026"
    key          = "challenge/terraform.tfstate"
    region       = "us-east-1"
    profile      = "lab"
    use_lockfile = true
  }
}

provider "aws" {
  region  = "us-east-1"
  profile = "lab"
}

resource "aws_vpc" "aziz" {
  cidr_block = "10.10.0.0/16"

  tags = {
    Name = "vpc-aziz"
  }
}