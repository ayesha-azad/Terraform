resource "aws_instance" "my-ec2" {
  ami = "ami-077d1b9f9a1902bbc"
  instance_type = "t3.nano"
  subnet_id = aws_subnet.private-subnet.id
  security_groups = [aws_security_group.ec2-sg.id]

  tags = {
    Name = "my-ec2"
  }
}