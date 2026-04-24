resource "aws_security_group" "nginx-sg" {
  vpc_id = aws_vpc.my-new-vpc.id
  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port = 80
    to_port = 80
    protocol = "tcp"
  }

  egress {
    cidr_blocks = ["0.0.0.0/0"]
    protocol = "-1"
    from_port = 0
    to_port = 0
  }

  tags = {
    Name = "nginx-sg"
  }
}