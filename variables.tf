variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "iam_username" {
  description = "IAM username"
  type        = string
  default     = "denis2233"
}

variable "iam_group_name" {
  description = "IAM group name"
  type        = string
  default     = "compute-admins"
}
