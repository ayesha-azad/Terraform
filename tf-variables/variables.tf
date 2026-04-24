variable "aws_instance_type" {
  description = "Add the type of AWS instance"
  type = string
  validation {
    # condition = var.aws_instance_type == "t3.micro" || var.aws_instance_type == "t3.nano"
    condition = contains(["t3.micro", "t3.nano"], var.aws_instance_type)
    error_message = "Only use t3.micro or t3.nano"
  }
}

variable "ec2-config" {
  type = object({
    v-size = number
    v-type = string
  })
  default = {
    v-size = 30
    v-type = "gp2"
  }
}

variable "additional-tags" {
  type = map(string)
  default = {}
}