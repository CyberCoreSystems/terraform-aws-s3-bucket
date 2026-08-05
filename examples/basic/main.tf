terraform {
  required_version = ">= 1.6"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0, < 7.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

module "bucket" {
  source      = "../../"
  bucket_name = "iacbazaar-example-bucket-12345"

  tags = {
    Environment = "example"
    ManagedBy   = "iac-bazaar"
  }
}

output "bucket_arn" {
  value = module.bucket.bucket_arn
}
