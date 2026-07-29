# dependabot-tf-gitref-test (INFRA-3307)

Throwaway sandbox to empirically verify which Terraform module source styles
Dependabot's `terraform` ecosystem opens update PRs for. See `main.tf`:

| Case | Source style | `ref` | Expectation |
| --- | --- | --- | --- |
| 1 | `git::https://…git` | tag `v5.0.0` | bump PR |
| 2 | `github.com/…` shorthand | tag `v4.17.2` | bump PR |
| 3 | `git::https://…git` | commit SHA of `v5.0.0` | **no** bump (known limitation) |
| 4 | Terraform Registry | `version = 4.3.0` | bump PR |

Part of the Dependabot-vs-Renovate spike. Safe to delete after the run.
