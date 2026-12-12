# infra/envs/prod/providers.tf
# Credentials are NOT set here. The provider uses the standard AWS
# credential chain, which picks up the AWS_ACCESS_KEY_ID /
# AWS_SECRET_ACCESS_KEY environment variables exported in CI.
# Never hard-code access_key / secret_key in .tf files.

variable "aws_region" {
  type    = string
  default = "eu-west-2"
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      env         = "prod"
      owner       = "platform-team"
      cost_centre = "web-app"
      managed_by  = "terraform"
    }
  }
}
