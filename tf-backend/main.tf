terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.40.0"
    }
  }
  backend "s3" {
    bucket = "ayeshaazads-bucket"
    key = "backend.tfstate"
    region = "eu-north-1"
  }
}

provider "aws" {
    region = "eu-north-1"
}

resource "aws_instance" "new-instance" {
    ami = "ami-077d1b9f9a1902bbc"
    instance_type = "t3.nano"
    tags = {
        Name = "NewInstance"
    }
}