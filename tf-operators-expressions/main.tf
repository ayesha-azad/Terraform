terraform {
  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "3.8.1"
    }
  }
}

resource "random_id" "rand_id" {
    # for_each = var.map-val-list => This will create random values for every key like random_id.rand_id["key"] will yield random values and the main mapped list remains the same.
  byte_length = 8
}

variable "numbers" {
  type = list(number)
  default = [ 0, 1, 2, 3, 4, 5 ]
}

variable "persons-list" {
  type = list(object({
    fname = string
    lname = string
    age = number 
  }))

  default = [ {
    fname = "Ayesha"
    lname = "Azad"
    age = 24
  }, {
    fname = "Umer"
    lname = "Azad"
    age = "22"
  } ]
}

locals {
  add = 2+2
  mul = 2*2
  eq = 2 != 3
}

variable "map-val-list" {
  type = map(string)
  default = {
    "one" = 1
    "two" = 2
  }
}

output "output-val" {
    # value = local.eq
    # value = [ for num in var.numbers : num * 2 ]
    # value = [ for person in var.persons-list : person.fname ]
    # value = [ for person in var.persons-list : person ]
    # value = [ for key, value in var.map-val-list : value*2]
    value = {
        for key, value in var.map-val-list : key => random_id.rand_id.hex
    }
}