variable "state_bucket_name" {
  description = "Name of the S3 bucket for Terraform state"
  type        = string
  default     = "tech1savvy-tf-state"
}

module "github_oidc" {
  source = "./modules/github-oidc"
}

module "terraform_homelab" {
  source = "./modules/terraform-homelab"

  oidc_provider_arn = module.github_oidc.oidc_provider_arn
  state_bucket_name = var.state_bucket_name
}

module "terraform_cloudflare" {
  source = "./modules/terraform-cloudflare"

  oidc_provider_arn = module.github_oidc.oidc_provider_arn
  state_bucket_name = var.state_bucket_name
}

output "oidc_provider_arn" {
  value       = module.github_oidc.oidc_provider_arn
  description = "ARN of the GitHub OIDC provider"
}

output "terraform_homelab_role_arn" {
  value       = module.terraform_homelab.iam_role_arn
  description = "ARN of the Terraform homelab role (repo:tech1savvy/homelab)"
}

output "terraform_cloudflare_role_arn" {
  value       = module.terraform_cloudflare.iam_role_arn
  description = "ARN of the Terraform cloudflare role (repo:tech1savvy/cloudflare)"
}

