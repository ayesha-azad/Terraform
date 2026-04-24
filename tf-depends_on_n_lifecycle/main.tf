terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.41.0"
    }
  }
}

provider "aws" {
  region = "eu-north-1"
}

resource "aws_vpc" "my-vpc" {
  cidr_block = "10.0.0.0/16"
}

resource "aws_subnet" "subnet" {
  cidr_block = "10.0.0.0/24"
  vpc_id = aws_vpc.my-vpc.id
}

resource "aws_security_group" "inbound-sg" {
    name = "web-server-sg"
    vpc_id = aws_vpc.my-vpc.id
  ingress {
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "my-webserver" {
  ami = "ami-0a0823e4ea064404d"
  instance_type = "t3.micro"
  vpc_security_group_ids = [aws_security_group.inbound-sg.id]
  depends_on = [ aws_security_group.inbound-sg ]
  subnet_id = aws_subnet.subnet.id
  associate_public_ip_address = true

  lifecycle {
    create_before_destroy = true
    # prevent_destroy = true
    replace_triggered_by = [ aws_security_group.inbound-sg, aws_security_group.inbound-sg.ingress ]
  
    precondition {
      condition = aws_security_group.inbound-sg.id != ""
      error_message = "Please add a security group"
    }

    postcondition {
      condition = self.public_ip != ""
      error_message = "Please enter a public IP address"
    }
  
  }
}