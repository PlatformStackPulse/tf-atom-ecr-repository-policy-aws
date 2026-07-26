output "enabled" {
  description = "Whether the module is enabled."
  value       = local.enabled
}

output "id" {
  description = "The id (repository name) of the ECR repository policy."
  value       = try(aws_ecr_repository_policy.this[0].id, null)
}

output "repository" {
  description = "Name of the repository the policy is attached to."
  value       = try(aws_ecr_repository_policy.this[0].repository, null)
}

output "registry_id" {
  description = "Registry id where the repository was created."
  value       = try(aws_ecr_repository_policy.this[0].registry_id, null)
}
