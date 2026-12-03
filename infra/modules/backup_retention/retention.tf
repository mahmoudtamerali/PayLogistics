resource "aws_s3_bucket_lifecycle_configuration" "lab_files_retention" {
  for_each = toset([
    "securecare-clean-199329817097",
    "securecare-uploads-199329817097"
  ])
  bucket = each.key

  rule {
    id     = "lab-files-5-years-retention"
    status = "Enabled"
    filter {}

    expiration {
      days = 1825
    }

    noncurrent_version_expiration {
      noncurrent_days = 90
    }
  }
}

resource "aws_s3_bucket_lifecycle_configuration" "audit_bucket_retention" {
  bucket = "config-bucket-199329817097"

  rule {
    id     = "audit-entries-1-year-retention"
    status = "Enabled"
    filter {}

    expiration {
      days = 365
    }

    noncurrent_version_expiration {
      noncurrent_days = 90
    }
  }
}

resource "aws_s3_bucket_lifecycle_configuration" "quarantine_bucket_retention" {
  bucket = "securecare-quarantine-199329817097"

  rule {
    id     = "quarantine-30-days-cleanup"
    status = "Enabled"
    filter {}

    expiration {
      days = 30
    }
  }
}

resource "aws_dynamodb_table" "visit_notes_ttl" {
  name         = "securecare-visit-notes"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "patient_id"
  range_key    = "note_id"

  attribute {
    name = "patient_id"
    type = "S"
  }

  attribute {
    name = "note_id"
    type = "S"
  }

  ttl {
    attribute_name = "expires_at"
    enabled        = true
  }

  lifecycle {
    ignore_changes = [attribute, billing_mode, hash_key, range_key]
  }
}

resource "aws_dynamodb_table" "appointments_ttl" {
  name         = "securecare-appointments"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "appointment_id"

  attribute {
    name = "appointment_id"
    type = "S"
  }

  ttl {
    attribute_name = "expires_at"
    enabled        = true
  }

  lifecycle {
    ignore_changes = [attribute, billing_mode, hash_key, range_key, global_secondary_index]
  }
}

resource "aws_cloudwatch_log_group" "app_logs_retention" {
  name              = "/ecs/securecare-app"
  retention_in_days = 90

  lifecycle {
    ignore_changes = [tags]
  }
}
