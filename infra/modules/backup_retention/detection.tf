# Detection and compliance checks: GuardDuty + AWS Config.
# Both cost money after the free trial, so everything is off unless
# enable_guardduty / enable_config is set to true (see detection_variables.tf).

data "aws_caller_identity" "current" {}

# ---------- GuardDuty ----------
# Watches CloudTrail, VPC flow logs and DNS logs and raises findings for
# suspicious activity (stolen keys, odd logins). First 30 days are free.
resource "aws_guardduty_detector" "main" {
  count  = var.enable_guardduty ? 1 : 0
  enable = true
}

# ---------- AWS Config ----------
# Records resource settings and checks them against rules.
# The rule results are the evidence for the Compliance Control Matrix.
resource "aws_s3_bucket" "config_logs" {
  count  = var.enable_config ? 1 : 0
  bucket = var.config_bucket_name
}

resource "aws_s3_bucket_public_access_block" "config_logs" {
  count                   = var.enable_config ? 1 : 0
  bucket                  = aws_s3_bucket.config_logs[0].id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

data "aws_iam_policy_document" "config_bucket" {
  count = var.enable_config ? 1 : 0

  statement {
    sid       = "ConfigCheckAcl"
    actions   = ["s3:GetBucketAcl", "s3:ListBucket"]
    resources = [aws_s3_bucket.config_logs[0].arn]
    principals {
      type        = "Service"
      identifiers = ["config.amazonaws.com"]
    }
  }

  statement {
    sid       = "ConfigWrite"
    actions   = ["s3:PutObject"]
    resources = ["${aws_s3_bucket.config_logs[0].arn}/AWSLogs/${data.aws_caller_identity.current.account_id}/Config/*"]
    principals {
      type        = "Service"
      identifiers = ["config.amazonaws.com"]
    }
    condition {
      test     = "StringEquals"
      variable = "s3:x-amz-acl"
      values   = ["bucket-owner-full-control"]
    }
  }
}

resource "aws_s3_bucket_policy" "config_logs" {
  count  = var.enable_config ? 1 : 0
  bucket = aws_s3_bucket.config_logs[0].id
  policy = data.aws_iam_policy_document.config_bucket[0].json
}

data "aws_iam_policy_document" "config_assume" {
  statement {
    actions = ["sts:AssumeRole"]
    principals {
      type        = "Service"
      identifiers = ["config.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "config" {
  count              = var.enable_config ? 1 : 0
  name               = "securecare-config-role"
  assume_role_policy = data.aws_iam_policy_document.config_assume.json
}

resource "aws_iam_role_policy_attachment" "config" {
  count      = var.enable_config ? 1 : 0
  role       = aws_iam_role.config[0].name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWS_ConfigRole"
}

resource "aws_config_configuration_recorder" "main" {
  count    = var.enable_config ? 1 : 0
  name     = "securecare-recorder"
  role_arn = aws_iam_role.config[0].arn

  recording_group {
    all_supported = true
  }
}

resource "aws_config_delivery_channel" "main" {
  count          = var.enable_config ? 1 : 0
  name           = "securecare-channel"
  s3_bucket_name = aws_s3_bucket.config_logs[0].id
  depends_on     = [aws_config_configuration_recorder.main, aws_s3_bucket_policy.config_logs]
}

resource "aws_config_configuration_recorder_status" "main" {
  count      = var.enable_config ? 1 : 0
  name       = aws_config_configuration_recorder.main[0].name
  is_enabled = true
  depends_on = [aws_config_delivery_channel.main]
}

# AWS managed rules. Each one maps to a row in the Compliance Control Matrix.
locals {
  config_rules = var.enable_config ? {
    "s3-public-read-blocked"   = "S3_BUCKET_PUBLIC_READ_PROHIBITED"    # HIPAA 164.312(a), PDPL Art. 4
    "s3-encrypted"             = "S3_BUCKET_SERVER_SIDE_ENCRYPTION_ENABLED" # PDPL Art. 4, GDPR Art. 32
    "dynamodb-pitr-on"         = "DYNAMODB_PITR_ENABLED"               # HIPAA 164.308(a)(7)
    "cloudtrail-on"            = "CLOUD_TRAIL_ENABLED"                 # HIPAA 164.312(b)
    "root-mfa-on"              = "ROOT_ACCOUNT_MFA_ENABLED"            # HIPAA 164.312(a)
    "iam-console-mfa-on"       = "MFA_ENABLED_FOR_IAM_CONSOLE_ACCESS"  # HIPAA 164.312(a)
  } : {}
}

resource "aws_config_config_rule" "managed" {
  for_each = local.config_rules
  name     = "securecare-${each.key}"

  source {
    owner             = "AWS"
    source_identifier = each.value
  }

  depends_on = [aws_config_configuration_recorder_status.main]
}
