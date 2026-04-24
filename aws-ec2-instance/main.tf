terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.40.0"
    }
  }
}

provider "aws" {
  region = var.region
}

resource "aws_instance" "my-server" {
  ami           = "ami-077d1b9f9a1902bbc"
  instance_type = "t3.nano"

  tags = {
    Name = "SampleServer"
  }
}