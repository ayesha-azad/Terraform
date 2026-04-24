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

resource "aws_vpc" "my-new-vpc" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name = "NewVPC"
  }
}

resource "aws_subnet" "public-subnet" {
  vpc_id = aws_vpc.my-new-vpc.id
  cidr_block = "10.0.1.0/24"

  tags = {
    Name = "PublicSubnet"
  }
}

resource "aws_subnet" "private-subnet" {
  vpc_id = aws_vpc.my-new-vpc.id
  cidr_block = "10.0.2.0/24"

  tags = {
    Name = "PrivateSubnet"
  }
}

resource "aws_internet_gateway" "my-igw" {
  vpc_id = aws_vpc.my-new-vpc.id
  
  tags = {
    Name = "MyIGW"
  }
}

resource "aws_route_table" "my-rtb" {
  vpc_id = aws_vpc.my-new-vpc.id

  route {
    gateway_id = aws_internet_gateway.my-igw.id
    cidr_block = "0.0.0.0/0"
  }
}

resource "aws_route_table_association" "assoc" {
  route_table_id = aws_route_table.my-rtb.id
  subnet_id = aws_subnet.public-subnet.id
}

resource "aws_instance" "my-server" {
  instance_type = "t3.nano"
  ami = "ami-077d1b9f9a1902bbc"
  subnet_id = aws_subnet.public-subnet.id

  tags = {
    Name = "my-server"
  }
}