terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.40.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "3.8.1"
    }
  }
}

provider "aws" {
    region = "eu-north-1"
}

resource "random_id" "rand_id" {
  byte_length = 8
}

resource "aws_s3_bucket" "mybucket" {
  bucket = "ayeshas-bucket-${random_id.rand_id.hex}"
}

resource "aws_s3_object" "html" {
  bucket = aws_s3_bucket.mybucket.id
  key = "index.html"
  source = "./index.html"
  content_type = "text/html"
}

resource "aws_s3_object" "style" {
  bucket = aws_s3_bucket.mybucket.id
  key = "style.css"
  source = "./style.css"
  content_type = "text/css"
}

resource "aws_s3_object" "js" {
  bucket = aws_s3_bucket.mybucket.id 
  key = "script.js"
  source = "./script.js"
  content_type = "application/javascript"
}

resource "aws_s3_bucket_policy" "allow_access" {
  bucket = aws_s3_bucket.mybucket.id
  policy = data.aws_iam_policy_document.allow_access.json
}

data "aws_iam_policy_document" "allow_access" {
  statement {
    sid = "PublicReadGetObject"
    effect = "Allow"
    principals {
      type = "*"
      identifiers = ["*"]
    }
    actions = ["s3:GetObject"]
    resources = ["${aws_s3_bucket.mybucket.arn}/*"]
  }
}

resource "aws_s3_bucket_public_access_block" "name" {
  bucket = aws_s3_bucket.mybucket.id

  block_public_acls = false
  block_public_policy = false 
  ignore_public_acls = false 
  restrict_public_buckets = false
}

resource "aws_s3_bucket_website_configuration" "config" {
  bucket = aws_s3_bucket.mybucket.id 

  index_document {
    suffix = "index.html"
  }
}

output "rand_id" {
  value = random_id.rand_id.hex
}

output "url" {
  value = aws_s3_bucket_website_configuration.config.website_endpoint
}