# configure terraform provider 

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~>5.0"
    }
  }

  backend "s3" {
    name           = "terraform-state-lock"
    key            = "terraform.tfstate"
    region         = var.aws_region
    dynamodb_table = "terraform-state-lock"
  }
}
