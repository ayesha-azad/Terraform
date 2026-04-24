terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.40.0"
    }
  }
}

provider "aws" {
    region = "eu-north-1"
}

locals {
  project = "project-01"
}

resource "aws_vpc" "my-new-vpc" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "${local.project}-vpc"
  }
}

resource "aws_subnet" "subnets" {
  cidr_block = "10.0.${count.index}.0/24"
  vpc_id = aws_vpc.my-new-vpc.id
  count = 2

  tags = {
    Name = "${local.project}-subnet-${count.index}"
  }
}

output "subnets" {
  value = aws_subnet.subnets[0].id
}