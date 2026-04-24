output "elastic-ip" {
  description = "Elastic IP of the instance is"
  value = aws_eip.eip.public_ip
}

output "instance-url" {
  description = "Url of the nginx-server"
  value = "http://${aws_eip.eip.public_ip}"
}