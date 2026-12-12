# terraform-aws-webapp

Terraform for a three-tier web app on AWS (eu-west-2), deployed by GitHub Actions.

## Layout
- `infra/bootstrap/` – one-time setup of the S3 state bucket and DynamoDB lock table (run locally by an admin)
- `infra/envs/prod/` – production config: S3 backend + AWS provider
- `.github/workflows/terraform.yml` – plan on PR, approval-gated apply on merge to `main`

## Setup
1. Run `terraform init && terraform apply` in `infra/bootstrap/` once.
2. Add repo secrets `AWS_ACCESS_KEY_ID` and `AWS_SECRET_ACCESS_KEY` (IAM user `tf-ci`).
3. Create a GitHub environment named `production` with required reviewers.
