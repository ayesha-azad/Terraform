resource "aws_security_group" "ec2-sg" {
  name = "ec2-sg"
  vpc_id = aws_vpc.my-vpc.id 
  ingress {
    protocol = "tcp"
    to_port = 22
    from_port = 22
    cidr_blocks = [ "0.0.0.0/0" ]
  }

  egress {
    protocol = "-1"
    to_port = 0
    from_port = 0
    cidr_blocks = [ "0.0.0.0/0" ]
  }

  tags = {
    Name = "ec2-sg"
  }
}