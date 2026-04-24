resource "aws_instance" "nginx-server" {
  ami = "ami-077d1b9f9a1902bbc"
  instance_type = "t3.nano"
  subnet_id = aws_subnet.public-subnet.id
  security_groups = [aws_security_group.nginx-sg.id]
  user_data = <<-EOF
    #!/bin/bash
    sudo yum update -y 
    sudo yum install httpd -y
    sudo systemctl start httpd 
    sudo systemctl enable httpd
    echo "<html><ht>Welcome to Ayesha Azad's server!</ht></html>" >> /var/www/html/index.html
    EOF
  tags = {
    Name = "nginx-server"
  }
}

resource "aws_eip" "eip" {
  instance = aws_instance.nginx-server.id
}