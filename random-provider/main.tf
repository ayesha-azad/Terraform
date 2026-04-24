terraform {
  required_providers {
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
    bucket = "ayeshaazads-bucket-${random_id.rand_id.hex}"
}

output "random_id_value" {
    value = random_id.rand_id.hex
}