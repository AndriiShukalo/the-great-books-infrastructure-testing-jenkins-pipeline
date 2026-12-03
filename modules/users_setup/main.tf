resource "aws_iam_user" "user" {
  for_each = var.users

  name                 = each.value.name
  path                 = each.value.path
  force_destroy        = each.value.force_destroy
  permissions_boundary = each.value.permissions_boundary
  tags                 = merge(var.tags, each.value.tags)
}

moved {
  from = aws_iam_user.dmytro
  to   = aws_iam_user.user["dmytro"]
}

moved {
  from = aws_iam_user.andrii
  to   = aws_iam_user.user["andrii"]
}

moved {
  from = aws_iam_user.bohdan
  to   = aws_iam_user.user["bohdan"]
}

moved {
  from = aws_iam_user.anna
  to   = aws_iam_user.user["anna"]
}

moved {
  from = aws_iam_user.vasyl
  to   = aws_iam_user.user["vasyl"]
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
