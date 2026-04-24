terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.40.0"
    }
  }
}

provider "aws" {
    region = "eu-north-1"
}

locals {
    users-data = yamldecode(file("./users.yaml")).users
    user-data-policy = flatten([ for users in local.users-data : [ for role in users.role : {
        username = users.username
        role = role
    }]])
}

resource "aws_iam_user" "users" {
  for_each = toset(local.users-data[*].username)
  name = each.value
}

resource "aws_iam_user_login_profile" "login-profile" {
  for_each = aws_iam_user.users
  user = each.value.name
  password_length = 12

  lifecycle {
    ignore_changes = [
      password_length,
      password_reset_required,
      pgp_key,
    ]
  }
}

resource "aws_iam_user_policy_attachment" "policy-attachment" {
  for_each = {
    for user in local.user-data-policy : "${user.username}-${user.role}" => user
  }
  user = aws_iam_user.users[each.value.username].name
  policy_arn = "arn:aws:iam::aws:policy/${each.value.role}"
}

output "output-data" {
  value = aws_iam_user.users
}