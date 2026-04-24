terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.41.0"
    }
  }
  backend "s3" {
    bucket = "ayeshaazads-bucket"
    dynamodb_table = "terraform-state-locking"
    region = "eu-north-1"
    key = "terraform.tfstate"
  }
}

resource "aws_instance" "my-web-server" {
  instance_type = "t3.micro"
  ami = "ami-0a0823e4ea064404d"

  tags = {
    Name = "my-server"
  }
}