terraform {
  required_version = ">= 1.5.0"

  backend "s3" {
    bucket       = "terraform-state-401442497650-us-east-1"
    key          = "aws-terraform-infrastructure/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}