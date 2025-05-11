variable "name_prefix" {
  description = "Prefix applied to resource names."
  type        = string
  default     = "secure-baseline"
}

variable "log_retention_days" {
  description = "CloudWatch Logs retention (days) for the CloudTrail log group."
  type        = number
  default     = 365
}

variable "alarm_email" {
  description = "Email subscribed to the security-alerts SNS topic. Empty string skips the subscription."
  type        = string
  default     = ""
}

variable "enable_config" {
  description = "Enable AWS Config recorder and managed rules."
  type        = bool
  default     = true
}

variable "enable_guardduty" {
  description = "Enable Amazon GuardDuty."
  type        = bool
  default     = true
}

variable "enable_security_hub" {
  description = "Enable AWS Security Hub with the CIS AWS Foundations standard."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Tags applied to all resources."
  type        = map(string)
  default = {
    ManagedBy = "terraform"
    Project   = "secure-baseline"
  }
}
