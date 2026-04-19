output "iam_role_arn" {
  description = "ARN of the Terraform state access IAM role"
  value       = aws_iam_role.this.arn
}

output "iam_role_name" {
  description = "Name of the Terraform state access IAM role"
  value       = aws_iam_role.this.name
}

output "policy_arn" {
  description = "ARN of the S3 state access policy"
  value       = aws_iam_policy.s3_state_access.arn
}