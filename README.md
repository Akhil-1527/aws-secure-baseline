# aws-secure-baseline

A Terraform module that lays down a hardened security baseline for an AWS
account — the controls I stand up first on any account, as code. One `terraform
apply` gives you org-grade logging, detection, and guardrails instead of a
click-through checklist.

## What it provisions

| Area | Resources |
|------|-----------|
| **Audit logging** | Multi-region CloudTrail, log-file validation, delivered to a **private, KMS-encrypted, versioned** S3 bucket **and** CloudWatch Logs |
| **Encryption** | Customer-managed KMS key with annual rotation; TLS-only bucket policy |
| **Identity** | Account-level S3 Block Public Access; strong IAM password policy (CIS-aligned) |
| **Config & compliance** | AWS Config recorder + delivery channel and 11 CIS-aligned managed rules |
| **Threat detection** | GuardDuty detector (S3 + malware protection); Security Hub with the CIS standard |
| **Alerting** | CloudWatch metric filters + alarms for the CIS monitoring controls (root usage, unauthorized calls, no-MFA logins, IAM/CloudTrail/SG changes) → SNS |

Everything is toggleable (`enable_config`, `enable_guardduty`, `enable_security_hub`)
so it drops into accounts that already run some of these.

## Usage

```hcl
module "baseline" {
  source = "github.com/Akhil-1527/aws-secure-baseline"

  name_prefix = "acme-prod"
  alarm_email = "security@example.com"

  tags = {
    ManagedBy   = "terraform"
    Environment = "production"
  }
}
```

See [`examples/complete`](examples/complete) for a runnable configuration.

```bash
cd examples/complete
terraform init
terraform plan
```

## Inputs

| Name | Description | Default |
|------|-------------|---------|
| `name_prefix` | Prefix for resource names | `secure-baseline` |
| `alarm_email` | Email subscribed to security alerts (empty = skip) | `""` |
| `log_retention_days` | CloudWatch Logs retention for CloudTrail | `365` |
| `enable_config` | Enable AWS Config + managed rules | `true` |
| `enable_guardduty` | Enable GuardDuty | `true` |
| `enable_security_hub` | Enable Security Hub + CIS standard | `true` |
| `tags` | Tags applied to all resources | `{ ManagedBy = "terraform" }` |

## Outputs

`cloudtrail_arn` · `cloudtrail_bucket` · `log_kms_key_arn` ·
`security_alerts_topic_arn` · `guardduty_detector_id` · `config_recorder_name`

## Notes

- The CIS metric filters expect CloudTrail to be delivering to the CloudWatch
  Logs group this module creates — that wiring is included.
- Security Hub and GuardDuty are per-region; apply in each region you operate,
  or pair with a delegated-admin setup for an organization.
- This sets the *baseline*. Pair it with SCPs at the Organizations level (a
  preventive layer this module intentionally leaves to the org account).
