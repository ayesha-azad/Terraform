locals {
  statement = "Hello World from Ayesha Azad!"
}

variable "perons-list" {
  type = list(string)
  default = [ "Ayesha", "Zia", "Sawaiyan", "Umer", "Sawaiyan", "Shafeeq" ]
}

output "output-val" {
  # value = lower(local.statement)
  # value = upper(local.statement)
  # value = startswith(local.statement, "Hello")
  # value = startswith(local.statement, "horrid")
  # value = split(" ", local.statement)
  # value = min(16, 90, 71, 5, 3)
  # value = abs(-15)
  # value = length(var.perons-list)
  # value = length("Ayesha")
  # value = join(":", var.perons-list)
#   value = [
#     for person in var.perons-list :
#     contains(["Ayesha"], person) 
#   ]
  # value = toset(var.perons-list)
  value = contains(var.perons-list, "Ayesha")
}