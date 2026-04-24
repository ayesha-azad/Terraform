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

resource "aws_s3_bucket" "new-bucket" {
    bucket = "ayeshaazads-bucket"
    
    force_destroy = true
}

resource "aws_s3_object" "file_upload" {
    bucket = aws_s3_bucket.new-bucket.bucket
    key    = "myfile.txt"
    source = "myfile.txt"
}