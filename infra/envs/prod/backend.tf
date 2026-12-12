# infra/envs/prod/backend.tf
# Remote state in S3 with locking.
# Backend blocks cannot use variables; values must be literals
# (or passed with `terraform init -backend-config=...`).
# No credentials here: the backend reads AWS_ACCESS_KEY_ID /
# AWS_SECRET_ACCESS_KEY from the environment set by the CI job.

terraform {
  required_version = ">= 1.10"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0" # verify the current major version on the Terraform Registry
    }
  }

  backend "s3" {
    bucket         = "acme-tfstate"           # created once by infra/bootstrap
    key            = "prod/terraform.tfstate" # one key per environment
    region         = "eu-west-2"
    encrypt        = true                     # server-side encryption of the state object
    dynamodb_table = "tf-locks"               # state locking

    # Terraform >= 1.10 alternative: S3-native locking, no DynamoDB table.
    # use_lockfile = true
  }
}
