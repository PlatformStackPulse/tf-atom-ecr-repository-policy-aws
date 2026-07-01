# Unit Tests for tf-atom-ecr-repository-policy-aws
#
# These tests use a mock AWS provider — no real AWS calls are made, no
# credentials required. They run under `terraform test -test-directory=tests/unit`.
#
# Run:         terraform test -test-directory=tests/unit
# Run verbose: terraform test -test-directory=tests/unit -verbose
#
# NOTE: assertions target values that are KNOWN at plan time (tf-label id,
# enabled flag, tag pass-throughs). Computed AWS ARNs/IDs are unknown under a
# mock provider and must not be asserted on.

mock_provider "aws" {}

# Standard tf-label inputs supplied to every run. `name`/`stage`/`namespace`
# drive the deterministic tf-label id ("eg-test-thing").
variables {
  namespace = "eg"
  stage     = "test"
  name      = "thing"
}

# ---------------------------------------------------------------------------
# Test: module is enabled and produces the expected tf-label context
# ---------------------------------------------------------------------------
run "creates_when_enabled" {
  command = plan

  assert {
    condition     = output.enabled == true
    error_message = "Module should report enabled == true when the enabled input defaults to true."
  }

  assert {
    condition     = module.this.id == "eg-test-thing"
    error_message = "tf-label id should be the delimiter-joined 'eg-test-thing'."
  }

  assert {
    condition     = module.this.tags["Namespace"] == "eg" && module.this.tags["Stage"] == "test"
    error_message = "tf-label tags should carry the Namespace and Stage inputs through."
  }
}

# ---------------------------------------------------------------------------
# Test: disabling the module short-circuits the tf-label context
# ---------------------------------------------------------------------------
run "disabled_creates_nothing" {
  command = plan

  variables {
    enabled = false
  }

  assert {
    condition     = output.enabled == false
    error_message = "Module should report enabled == false when enabled = false."
  }

  assert {
    condition     = module.this.id == ""
    error_message = "tf-label id should be empty when the module is disabled."
  }
}
