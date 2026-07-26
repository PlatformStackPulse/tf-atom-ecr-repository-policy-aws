# -----------------------------------------------------------------------------
# Complete example: tf-atom-ecr-repository-policy-aws
# -----------------------------------------------------------------------------

provider "aws" {
  region = "eu-west-1"
}

module "ecr_repository_policy" {
  source = "../../"

  namespace   = "eg"
  environment = "euw1"
  stage       = "app"
  name        = "images"

  repository = "example-repo"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "AllowCrossAccountPull"
        Effect    = "Allow"
        Principal = { AWS = "arn:aws:iam::123456789012:root" }
        Action = [
          "ecr:GetDownloadUrlForLayer",
          "ecr:BatchGetImage",
          "ecr:BatchCheckLayerAvailability"
        ]
      }
    ]
  })
}

output "policy_id" {
  description = "Id of the ECR repository policy."
  value       = module.ecr_repository_policy.id
}
