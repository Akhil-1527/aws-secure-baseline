# Complete example — apply the secure baseline to an account.
#
#   cd examples/complete
#   terraform init && terraform apply

terraform {
  required_version = ">= 1.3"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

module "baseline" {
  source = "../../"

  name_prefix = "acme-prod"
  alarm_email = "security@example.com"

  enable_config       = true
  enable_guardduty    = true
  enable_security_hub = true

  tags = {
    ManagedBy   = "terraform"
    Project     = "secure-baseline"
    Environment = "production"
  }
}

output "cloudtrail_bucket" {
  value = module.baseline.cloudtrail_bucket
}

output "security_alerts_topic_arn" {
  value = module.baseline.security_alerts_topic_arn
}
