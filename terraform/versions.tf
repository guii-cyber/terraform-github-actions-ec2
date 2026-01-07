terraform {
  required_version = ">= 1.5.0"

  backend "s3" {
    bucket  = "guillaume-tfstate-iac-ec2-2026"
    key     = "iac-ec2/terraform.tfstate"
    region  = "us-east-1"
    encrypt = true
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}
