# -----------------------------------------------------------------------------
# Module-Specific Variables
#
# Note: Standard labeling variables (enabled, namespace, tenant, environment,
# stage, name, delimiter, attributes, tags, label_order, etc.) are provided
# by context.tf via the tf-label module.
# -----------------------------------------------------------------------------

variable "repository" {
  description = "Name of the ECR repository to attach the policy to."
  type        = string

  validation {
    condition     = length(var.repository) > 0
    error_message = "repository must be a non-empty string."
  }
}

variable "policy" {
  description = "JSON repository policy document."
  type        = string

  validation {
    condition     = can(jsondecode(var.policy))
    error_message = "policy must be a valid JSON document."
  }
}
