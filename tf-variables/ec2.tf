locals {
  tag-name = "my-server"
}

resource "aws_instance" "my-server" {
  ami = "ami-077d1b9f9a1902bbc"
  instance_type = ""

  root_block_device {
    delete_on_termination = true
    volume_size = var.ec2-config.v-size
    volume_type = var.ec2-config.v-type
  }

  tags = merge(var.additional-tags, {
    Name = local.tag-name
  })
}