data "aws_ami" "name" {
  most_recent = true
  owners = ["amazon"]
}

resource "aws_instance" "my-server" {
    ami = data.aws_ami.name.id
    instance_type = "t3.nano"
    tags = {
        Name = "my-server"
    }
}

output "aws-ami-name" {
  value = data.aws_ami.name.id
}