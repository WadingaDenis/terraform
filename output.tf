output "iam_user_name" {
  description = "The IAM user name"
  value       = aws_iam_user.denis2233.name
}

output "iam_user_arn" {
  description = "The ARN of the IAM user"
  value       = aws_iam_user.denis2233.arn
}

output "iam_group_name" {
  description = "The IAM group name"
  value       = aws_iam_group.compute_admins.name
}

output "iam_group_arn" {
  description = "The ARN of the IAM group"
  value       = aws_iam_group.compute_admins.arn
}

output "access_key_id" {
  description = "The access key ID for the IAM user"
  value       = aws_iam_access_key.denis2233_key.id
  sensitive   = true
}

output "secret_access_key" {
  description = "The secret access key for the IAM user"
  value       = aws_iam_access_key.denis2233_key.secret
  sensitive   = true
}
