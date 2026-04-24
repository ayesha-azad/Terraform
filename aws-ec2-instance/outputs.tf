output "public-elastic-ip" {
  value = aws_instance.my-server.public_ip
}