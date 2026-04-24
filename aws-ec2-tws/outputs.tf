# output "public-ip" {
#   value = aws_instance.my-webserver[*].public_ip
# }

# output "public-dns" {
#   value = aws_instance.my-webserver[*].public_dns
# }

# output "private-ip" {
#   value = aws_instance.my-webserver[*].private_ip
# }

output "public-ip" {
  value = [
    for key, val in aws_instance.my-webserver : val.public_ip
  ]
}

output "public-dns" {
  value = [
    for key, val in aws_instance.my-webserver : val.public_dns
  ]
}

output "private-ip" {
  value = [
    for key, val in aws_instance.my-webserver : val.private_ip
  ]
}