data "aws_caller_identity" "name" {
}

output "caller-id" {
  value = data.aws_caller_identity.name
}