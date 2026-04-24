resource "aws_key_pair" "terra-key" {
  key_name = "terra-key"
  public_key = file("./id_ed25519.pub")
}

resource "aws_default_vpc" "my-vpc" {
}

resource "aws_security_group" "ec2-sg" {
  name = "ec2-sg"
  description = "Another security group"

  ingress {
    to_port = 22
    from_port = 22
    protocol = "tcp"
    cidr_blocks = [ "0.0.0.0/0" ]
    description = "SSH"
  }

  ingress {
    to_port = 80
    from_port = 80
    protocol = "tcp"
    cidr_blocks = [ "0.0.0.0/0" ]
    description = "HTTP"
  }

  ingress {
    to_port = 8000
    from_port = 8000
    protocol = "tcp"
    cidr_blocks = [ "0.0.0.0/0" ]
    description = "Ayeshas App"
  }

  egress {
    to_port = 0
    from_port = 0
    protocol = "-1"
    cidr_blocks = [ "0.0.0.0/0" ]
  }
}

resource "aws_instance" "my-webserver" {
  for_each = tomap({
    micro = "t3.micro", 
    nano = "t3.nano" 
  })
  ami = "ami-0a0823e4ea064404d"
  instance_type = "t3.micro"
  security_groups = [ aws_security_group.ec2-sg.name ]
  key_name = aws_key_pair.terra-key.key_name
  user_data = file("./install_nginx.sh")

  root_block_device {
    delete_on_termination = true
    volume_size = 10
    volume_type = "gp2"
  }

  tags = { 
    Name = "${var.instance-name}-${each.key}"
  }
}