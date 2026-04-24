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

resource "aws_vpc" "my-vpc" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "${local.project}-vpc"
  }
}

resource "aws_subnet" "subnets" {
  cidr_block = "10.0.${count.index}.0/24"
  vpc_id = aws_vpc.my-vpc.id
  count = 2 

  tags = {
    Name = "${local.project}-subnet-${count.index}"
  }
}

# resource "aws_instance" "my-web-server" {
#   ami = "ami-0a0823e4ea064404d"
#   instance_type = "t3.nano"
#   # subnet_id = count.index > 1 ? aws_subnet.subnets[1].id : aws_subnet.subnets[0].id
#   subnet_id = element(aws_subnet.subnets[*].id, count.index % length(aws_subnet.subnets))
#   # The above function will select element on the basis of index value. But it will use module operator to ensure that the index of count does not exceed the length of list of subnets.
#   count = 4

#   tags = {
#     Name = "my-web-server-${count.index}"
#   }
# }

# I have hard coded things 
# resource "aws_instance" "my-web-server" {
#   ami = count.index == 0 ? "ami-080254318c2d8932f" : "ami-0a0823e4ea064404d"
#   instance_type = "t3.micro"
#   count = 2
#   subnet_id = aws_subnet.subnets[count.index].id

#   tags = {
#     Name = "my-web-server-${count.index}"
#   }
# }

# resource "aws_instance" "my-web-server" {
#     count = length(var.ec2-config)
#     ami = var.ec2-config[count.index].ami
#     instance_type = var.ec2-config[count.index].instance_type
#     subnet_id = element(aws_subnet.subnets[*].id, count.index % length(var.ec2-config))
#   tags = {
#     Name = "${local.project}-instance-${count.index}"
#   }
# }

resource "aws_instance" "my-web-server" {
  for_each = var.ec2-map
  ami = each.value.ami
  instance_type = each.value.instance_type
  subnet_id = element(aws_subnet.subnets[*].id, index(keys(var.ec2-map), each.key) % length(var.ec2-map))

  tags = {
    Name = "${local.project}-instance-${each.key}"
  }
}

variable "names" {
  default = ["Ayesha", "Umer", "Sawaiyan"]
}

variable "persons-set" {
  type = set(string)
  default = [ "Ayesha", "Umer", "Summaiya", "Zia", "Ayesha" ]
}

variable "map_data" {
  type = map(number)
  default = {
    a = 1
    b = 2 
  }  
}

output "output-val" {
  # value = [ for name in var.names : upper(name)]
  # value = var.persons-set
  # value = anytrue([ for person in var.persons-set : true if person == "Ayesha"])
  value = { for key, val in var.map_data : key => val * 2}
}
