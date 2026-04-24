data "aws_vpc" "name" {
#   tags = {
#     Name = "my-vpc"
#   }
}

resource "aws_vpc" "name" {
  cidr_block = "10.0.0.0/16"
}

output "my-vpc" {
  value = data.aws_vpc.name.id
}