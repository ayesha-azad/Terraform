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

data "aws_vpc" "my-vpc"{
}

data "aws_subnet" "name" {
  filter {
    name = "vpc-id"
    values = [data.aws_vpc.my-vpc.id]
  }
  tags = {
    Name = "one"
  }
}

data "aws_security_group" "name" {
  # filter {
  #   name = "sg"
  #   values = ["sg-*"]
  # }
  tags = {
    Name = "two"
  }
}

resource "aws_instance" "my-server" {
    
    ami = "ami-077d1b9f9a1902bbc"
    instance_type = "t3.nano"
    user_data = file("install.sh")
    subnet_id = data.aws_subnet.name.id
    vpc_security_group_ids = [data.aws_security_group.name.id]
}