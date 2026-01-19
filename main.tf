# Create IAM user
resource "aws_iam_user" "denis2233" {
  name = var.iam_username

  tags = {
    Name        = "Denis User"
    Environment = "Production"
  }
}

# Create IAM group
resource "aws_iam_group" "compute_admins" {
  name = var.iam_group_name
}

# Add user to group
resource "aws_iam_user_group_membership" "denis2233_group_membership" {
  user = aws_iam_user.denis2233.name

  groups = [
    aws_iam_group.compute_admins.name
  ]
}

# Attach compute full access policy to group
resource "aws_iam_group_policy_attachment" "compute_full_access" {
  group      = aws_iam_group.compute_admins.name
  policy_arn = "arn:aws:iam::aws:policy/ElasticComputeCloudFullAccess"
}

# Create access key for the user
resource "aws_iam_access_key" "denis2233_key" {
  user = aws_iam_user.denis2233.name
}
