data "aws_availability_zones" "name" {
}

output "avail-zones" {
  value = data.aws_availability_zones.name
}