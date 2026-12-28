resource "aws_iam_group" "iam_group" {
  name = "cmtr-sdlada1n-iam-group"
  path = "/"
}

resource "aws_iam_policy" "s3_write_only" {
  name        = "cmtr-sdlada1n-iam-policy"
  description = "Grant write-only object permissions to cmtr-sdlada1n-bucket-1798456104"

  policy = templatefile("${path.module}/policy.json", {
    bucket_name = "cmtr-sdlada1n-bucket-1798456104"
  })

  tags = {
    Project = "cmtr-sdlada1n"
  }
}

resource "aws_iam_role" "iam_ec2_role" {
  name = "cmtr-sdlada1n-iam-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
        Action = "sts:AssumeRole"
      }
    ]
  })

  tags = {
    Project = "cmtr-sdlada1n"
  }
}

resource "aws_iam_role_policy_attachment" "s3_write_only_attach" {
  role       = aws_iam_role.iam_ec2_role.id
  policy_arn = aws_iam_policy.s3_write_only.arn
}

resource "aws_iam_instance_profile" "ec2_profile" {
  name = "cmtr-sdlada1n-iam-instance-profile"
  role = aws_iam_role.iam_ec2_role.name

  tags = {
    Project = "cmtr-sdlada1n"
  }
}
