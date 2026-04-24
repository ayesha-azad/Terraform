data "aws_region" "name" {
}

output "regions" {
  value = data.aws_region.name
}