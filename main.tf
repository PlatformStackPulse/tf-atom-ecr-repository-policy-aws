resource "aws_ecr_repository_policy" "this" {
  count = module.this.enabled ? 1 : 0

  repository = var.repository_name
  policy     = var.policy
}
