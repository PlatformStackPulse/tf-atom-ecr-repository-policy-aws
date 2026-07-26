# -----------------------------------------------------------------------------
# tf-atom-ecr-repository-policy-aws
#
# Single-resource atom: one aws_ecr_repository_policy, gated by the standard
# `enabled` flag from context.tf. This resource has no tags.
# -----------------------------------------------------------------------------

resource "aws_ecr_repository_policy" "this" {
  count = local.enabled ? 1 : 0

  repository = var.repository
  policy     = var.policy
}
