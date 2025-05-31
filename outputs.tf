output "cloudtrail_arn" {
  description = "ARN of the multi-region CloudTrail."
  value       = aws_cloudtrail.this.arn
}

output "cloudtrail_bucket" {
  description = "S3 bucket storing CloudTrail logs."
  value       = aws_s3_bucket.trail.id
}

output "log_kms_key_arn" {
  description = "KMS key used to encrypt logs."
  value       = aws_kms_key.logs.arn
}

output "security_alerts_topic_arn" {
  description = "SNS topic that receives CIS alarm notifications."
  value       = aws_sns_topic.security_alerts.arn
}

output "guardduty_detector_id" {
  description = "GuardDuty detector ID (null if disabled)."
  value       = try(aws_guardduty_detector.this[0].id, null)
}

output "config_recorder_name" {
  description = "AWS Config recorder name (null if disabled)."
  value       = try(aws_config_configuration_recorder.this[0].name, null)
}
