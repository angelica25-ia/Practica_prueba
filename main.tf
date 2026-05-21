terraform {
  required_version = ">= 1.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}
module "vpc" {
  source = "./vpc_modulo"

  cidr_block = "10.0.0.0/16"
  vpc_name = "vpc-prueba2"
  environment = "dev"
}