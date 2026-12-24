terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

   backend "s3" {
      bucket       = "terraform-remote-state-file-s3" # Must already exist
      key          = "terraform.tfstate"       # Path inside the bucket
      region       = "us-east-1"
      encrypt      = true                              # Encrypts state at rest
      use_lockfile = true                              # Enables native S3 locking (.tflock)
    }
}

# Configure the AWS Provider
provider "aws" {
  region = "us-east-1"
}