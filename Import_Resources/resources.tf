resource "aws_iam_policy" "iam_policy" {
  name        = "cmtr-sdlada1n-iam-policy"
  path        = "/"
  description = "Custom role with limited permissions"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "ec2:*",
          "s3:*"
        ]
        Resource = "*"
      }
    ]
  })
}
