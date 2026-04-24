provider "aws" {
  region = "eu-north-1"
}

module "vpc" {
    source  = "terraform-aws-modules/vpc/aws"
    version = "6.6.1"

    name = "test-vpc"
    cidr = "10.0.0.0/16"

    azs = ["eu-north-1a", "eu-north1-b", "eu-north-1c"]
    private_subnets = ["10.0.0.0/24"]
    public_subnets = ["10.0.1.0/24"]
}