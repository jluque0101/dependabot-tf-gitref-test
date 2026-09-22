# INFRA-3307 empirical test: does Dependabot's terraform updater bump
# git-sourced modules? Four cases side by side. Dependabot only parses the
# `source`/`version` strings (it does not run terraform), so the module bodies
# intentionally omit real inputs.

# CASE 1 — git::https source pinned to a semver TAG. Expectation: BUMP PR.
module "vpc_gitref_tag" {
  source = "git::https://github.com/terraform-aws-modules/terraform-aws-vpc.git?ref=v6.7.3"
}

# CASE 2 — github.com shorthand source pinned to a semver TAG. Expectation: BUMP PR.
module "sg_gitref_tag" {
  source = "github.com/terraform-aws-modules/terraform-aws-security-group?ref=v4.17.2"
}

# CASE 3 — git::https source pinned to a COMMIT SHA (the SHA of tag v5.0.0).
# Expectation: NO bump (documented Dependabot limitation, dependabot-core #10926/#10787).
module "vpc_gitref_sha" {
  source = "git::https://github.com/terraform-aws-modules/terraform-aws-vpc.git?ref=26c38a66f12e7c6c93b6a2ba127ad68981a48671"
}

# CASE 4 — Terraform Registry module (baseline both tools support). Expectation: BUMP PR.
module "acm_registry" {
  source  = "terraform-aws-modules/acm/aws"
  version = "4.3.0"
}
