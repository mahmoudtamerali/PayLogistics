variable "enable_guardduty" {
  description = "GuardDuty is free for 30 days, then billed by usage. Set a Budget Alert before turning it on."
  type        = bool
  default     = false
}

variable "enable_config" {
  description = "AWS Config is billed per recorded change and per rule check. Set a Budget Alert before turning it on."
  type        = bool
  default     = false
}

variable "config_bucket_name" {
  description = "Globally unique name for the new S3 bucket that stores AWS Config files (only used when enable_config is true)."
  type        = string
  default     = "securecare-config-logs-change-me"
}
