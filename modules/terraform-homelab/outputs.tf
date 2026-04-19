output "iam_role_arn" {
  description = "ARN of the Terraform homelab IAM role"
  value       = aws_iam_role.this.arn
}

output "iam_role_name" {
  description = "Name of the Terraform homelab IAM role"
  value       = aws_iam_role.this.name
}

output "policy_arn" {
  description = "ARN of the homelab access policy"
  value       = aws_iam_policy.homelab_access.arn
}