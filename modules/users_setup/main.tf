terraform {
  required_version = ">= 1.3.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 3.0"
    }
  }
}

resource "aws_iam_user" "user" {
  for_each = var.users

  name                 = each.value.name
  path                 = each.value.path
  force_destroy        = each.value.force_destroy
  permissions_boundary = each.value.permissions_boundary
  tags                 = merge(var.tags, each.value.tags)
}

resource "aws_iam_group" "developers" {
  name = var.group_name
}

resource "aws_iam_user_group_membership" "developers" {
  for_each = aws_iam_user.user
  user   = each.value.name
  groups = [aws_iam_group.developers.name]
}

resource "aws_iam_group_policy" "developers_inline" {
  name  = "developer-policy"
  group = aws_iam_group.developers.name

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect   = "Allow"
        Action   = ["s3:*"]
        Resource = "*"
      },
      {
        Effect   = "Allow"
        Action   = ["ec2:*"]
        Resource = "*"
      },
      {
        Effect   = "Allow"
        Action   = ["iam:*"]
        Resource = "*"
      },
    ]
  })
}
