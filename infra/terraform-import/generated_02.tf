# __generated__ by Terraform
# Please review these resources and move them into your main configuration files.

# __generated__ by Terraform from "securecare-scanner"
resource "aws_ecr_repository" "securecare_scanner" {
  force_delete         = null
  image_tag_mutability = "MUTABLE"
  name                 = "securecare-scanner"
  region               = "eu-west-1"
  tags = {
    ManagedBy = "terraform"
    Phase     = "1"
    Project   = "SecureCare"
  }
  tags_all = {
    ManagedBy = "terraform"
    Phase     = "1"
    Project   = "SecureCare"
  }
  encryption_configuration {
    encryption_type = "AES256"
    kms_key         = null
  }
  image_scanning_configuration {
    scan_on_push = true
  }
}

# __generated__ by Terraform from "securecare-xray-daemon"
resource "aws_ecr_repository" "securecare_xray_daemon" {
  force_delete         = null
  image_tag_mutability = "MUTABLE"
  name                 = "securecare-xray-daemon"
  region               = "eu-west-1"
  tags = {
    ManagedBy = "terraform"
    Phase     = "1"
    Project   = "SecureCare"
  }
  tags_all = {
    ManagedBy = "terraform"
    Phase     = "1"
    Project   = "SecureCare"
  }
  encryption_configuration {
    encryption_type = "AES256"
    kms_key         = null
  }
  image_scanning_configuration {
    scan_on_push = true
  }
}

# __generated__ by Terraform from "https://sqs.eu-west-1.amazonaws.com/199329817097/securecare-scan-dlq"
resource "aws_sqs_queue" "securecare_scan_dlq" {
  content_based_deduplication       = false
  deduplication_scope               = null
  delay_seconds                     = 0
  fifo_queue                        = false
  fifo_throughput_limit             = null
  kms_data_key_reuse_period_seconds = 300
  kms_master_key_id                 = null
  max_message_size                  = 262144
  message_retention_seconds         = 1209600
  name                              = "securecare-scan-dlq"
  name_prefix                       = null
  policy                            = null
  receive_wait_time_seconds         = 0
  redrive_allow_policy              = null
  redrive_policy                    = null
  region                            = "eu-west-1"
  sqs_managed_sse_enabled           = true
  tags = {
    ManagedBy = "terraform"
    Phase     = "1"
    Project   = "SecureCare"
  }
  tags_all = {
    ManagedBy = "terraform"
    Phase     = "1"
    Project   = "SecureCare"
  }
  visibility_timeout_seconds = 30
}

# __generated__ by Terraform from "https://sqs.eu-west-1.amazonaws.com/199329817097/securecare-scan"
resource "aws_sqs_queue" "securecare_scan" {
  content_based_deduplication       = false
  deduplication_scope               = null
  delay_seconds                     = 0
  fifo_queue                        = false
  fifo_throughput_limit             = null
  kms_data_key_reuse_period_seconds = 300
  kms_master_key_id                 = null
  max_message_size                  = 262144
  message_retention_seconds         = 345600
  name                              = "securecare-scan"
  name_prefix                       = null
  policy = jsonencode({
    Statement = [{
      Action = "sqs:SendMessage"
      Condition = {
        ArnEquals = {
          "aws:SourceArn" = "arn:aws:s3:::securecare-uploads-199329817097"
        }
        StringEquals = {
          "aws:SourceAccount" = "199329817097"
        }
      }
      Effect = "Allow"
      Principal = {
        Service = "s3.amazonaws.com"
      }
      Resource = "arn:aws:sqs:eu-west-1:199329817097:securecare-scan"
      Sid      = "AllowUploadsBucketToNotify"
    }]
    Version = "2012-10-17"
  })
  receive_wait_time_seconds = 20
  redrive_allow_policy      = null
  redrive_policy = jsonencode({
    deadLetterTargetArn = "arn:aws:sqs:eu-west-1:199329817097:securecare-scan-dlq"
    maxReceiveCount     = 3
  })
  region                  = "eu-west-1"
  sqs_managed_sse_enabled = true
  tags = {
    ManagedBy = "terraform"
    Phase     = "1"
    Project   = "SecureCare"
  }
  tags_all = {
    ManagedBy = "terraform"
    Phase     = "1"
    Project   = "SecureCare"
  }
  visibility_timeout_seconds = 300
}

# __generated__ by Terraform from "securecare-patients"
resource "aws_dynamodb_table" "securecare_patients" {
  billing_mode                = "PAY_PER_REQUEST"
  deletion_protection_enabled = false
  hash_key                    = "patient_id"
  name                        = "securecare-patients"
  range_key                   = null
  read_capacity               = 0
  region                      = "eu-west-1"
  restore_backup_arn          = null
  restore_date_time           = null
  restore_source_name         = null
  restore_source_table_arn    = null
  restore_to_latest_time      = null
  stream_enabled              = false
  stream_view_type            = null
  table_class                 = "STANDARD"
  tags                        = {}
  tags_all                    = {}
  write_capacity              = 0
  attribute {
    name = "patient_id"
    type = "S"
  }
  point_in_time_recovery {
    enabled                 = true
    recovery_period_in_days = 35
  }
  server_side_encryption {
    enabled     = true
    kms_key_arn = "arn:aws:kms:eu-west-1:199329817097:key/a5a38cac-f23c-4cbc-8524-8b5de906cb82"
  }
  ttl {
    attribute_name = null
    enabled        = false
  }
}

# __generated__ by Terraform from "securecare-assignments"
resource "aws_dynamodb_table" "securecare_assignments" {
  billing_mode                = "PAY_PER_REQUEST"
  deletion_protection_enabled = false
  hash_key                    = "clinician_id"
  name                        = "securecare-assignments"
  range_key                   = "patient_id"
  read_capacity               = 0
  region                      = "eu-west-1"
  restore_backup_arn          = null
  restore_date_time           = null
  restore_source_name         = null
  restore_source_table_arn    = null
  restore_to_latest_time      = null
  stream_enabled              = false
  stream_view_type            = null
  table_class                 = "STANDARD"
  tags = {
    ManagedBy = "terraform"
    Phase     = "1"
    Project   = "SecureCare"
  }
  tags_all = {
    ManagedBy = "terraform"
    Phase     = "1"
    Project   = "SecureCare"
  }
  write_capacity = 0
  attribute {
    name = "clinician_id"
    type = "S"
  }
  attribute {
    name = "patient_id"
    type = "S"
  }
  global_secondary_index {
    name               = "ByPatient"
    non_key_attributes = []
    projection_type    = "ALL"
    read_capacity      = 0
    write_capacity     = 0
    key_schema {
      attribute_name = "patient_id"
      key_type       = "HASH"
    }
    key_schema {
      attribute_name = "clinician_id"
      key_type       = "RANGE"
    }
  }
  point_in_time_recovery {
    enabled                 = true
    recovery_period_in_days = 35
  }
  server_side_encryption {
    enabled     = true
    kms_key_arn = "arn:aws:kms:eu-west-1:199329817097:key/a5a38cac-f23c-4cbc-8524-8b5de906cb82"
  }
  ttl {
    attribute_name = null
    enabled        = false
  }
}

# __generated__ by Terraform from "securecare-files"
resource "aws_dynamodb_table" "securecare_files" {
  billing_mode                = "PAY_PER_REQUEST"
  deletion_protection_enabled = false
  hash_key                    = "fileId"
  name                        = "securecare-files"
  range_key                   = null
  read_capacity               = 0
  region                      = "eu-west-1"
  restore_backup_arn          = null
  restore_date_time           = null
  restore_source_name         = null
  restore_source_table_arn    = null
  restore_to_latest_time      = null
  stream_enabled              = false
  stream_view_type            = null
  table_class                 = "STANDARD"
  tags                        = {}
  tags_all                    = {}
  write_capacity              = 0
  attribute {
    name = "createdAt"
    type = "S"
  }
  attribute {
    name = "fileId"
    type = "S"
  }
  attribute {
    name = "patient_id"
    type = "S"
  }
  global_secondary_index {
    name               = "ByPatient"
    non_key_attributes = []
    projection_type    = "ALL"
    read_capacity      = 0
    write_capacity     = 0
    key_schema {
      attribute_name = "patient_id"
      key_type       = "HASH"
    }
    key_schema {
      attribute_name = "createdAt"
      key_type       = "RANGE"
    }
  }
  point_in_time_recovery {
    enabled                 = true
    recovery_period_in_days = 35
  }
  server_side_encryption {
    enabled     = true
    kms_key_arn = "arn:aws:kms:eu-west-1:199329817097:key/a5a38cac-f23c-4cbc-8524-8b5de906cb82"
  }
  ttl {
    attribute_name = null
    enabled        = false
  }
}

# __generated__ by Terraform from "securecare-data-requests"
resource "aws_dynamodb_table" "securecare_data_requests" {
  billing_mode                = "PAY_PER_REQUEST"
  deletion_protection_enabled = false
  hash_key                    = "patient_id"
  name                        = "securecare-data-requests"
  range_key                   = "request_id"
  read_capacity               = 0
  region                      = "eu-west-1"
  restore_backup_arn          = null
  restore_date_time           = null
  restore_source_name         = null
  restore_source_table_arn    = null
  restore_to_latest_time      = null
  stream_enabled              = false
  stream_view_type            = null
  table_class                 = "STANDARD"
  tags                        = {}
  tags_all                    = {}
  write_capacity              = 0
  attribute {
    name = "patient_id"
    type = "S"
  }
  attribute {
    name = "request_id"
    type = "S"
  }
  attribute {
    name = "requested_at"
    type = "S"
  }
  attribute {
    name = "status"
    type = "S"
  }
  global_secondary_index {
    name               = "ByStatus"
    non_key_attributes = []
    projection_type    = "ALL"
    read_capacity      = 0
    write_capacity     = 0
    key_schema {
      attribute_name = "status"
      key_type       = "HASH"
    }
    key_schema {
      attribute_name = "requested_at"
      key_type       = "RANGE"
    }
  }
  point_in_time_recovery {
    enabled                 = true
    recovery_period_in_days = 35
  }
  server_side_encryption {
    enabled     = true
    kms_key_arn = "arn:aws:kms:eu-west-1:199329817097:key/a5a38cac-f23c-4cbc-8524-8b5de906cb82"
  }
  ttl {
    attribute_name = null
    enabled        = false
  }
}

# __generated__ by Terraform from "paylogistics-app"
resource "aws_ecr_repository" "paylogistics_app" {
  force_delete         = null
  image_tag_mutability = "MUTABLE"
  name                 = "paylogistics-app"
  region               = "eu-west-1"
  tags                 = {}
  tags_all             = {}
  encryption_configuration {
    encryption_type = "AES256"
    kms_key         = null
  }
  image_scanning_configuration {
    scan_on_push = true
  }
}

# __generated__ by Terraform from "securecare-visit-notes"
resource "aws_dynamodb_table" "securecare_visit_notes" {
  billing_mode                = "PAY_PER_REQUEST"
  deletion_protection_enabled = false
  hash_key                    = "patient_id"
  name                        = "securecare-visit-notes"
  range_key                   = "note_id"
  read_capacity               = 0
  region                      = "eu-west-1"
  restore_backup_arn          = null
  restore_date_time           = null
  restore_source_name         = null
  restore_source_table_arn    = null
  restore_to_latest_time      = null
  stream_enabled              = false
  stream_view_type            = null
  table_class                 = "STANDARD"
  tags                        = {}
  tags_all                    = {}
  write_capacity              = 0
  attribute {
    name = "note_id"
    type = "S"
  }
  attribute {
    name = "patient_id"
    type = "S"
  }
  point_in_time_recovery {
    enabled                 = true
    recovery_period_in_days = 35
  }
  server_side_encryption {
    enabled     = true
    kms_key_arn = "arn:aws:kms:eu-west-1:199329817097:key/a5a38cac-f23c-4cbc-8524-8b5de906cb82"
  }
  ttl {
    attribute_name = "expires_at"
    enabled        = true
  }
}

# __generated__ by Terraform
resource "aws_sns_topic" "securecare_alarms" {
  application_failure_feedback_role_arn    = null
  application_success_feedback_role_arn    = null
  application_success_feedback_sample_rate = 0
  archive_policy                           = null
  content_based_deduplication              = false
  delivery_policy                          = null
  display_name                             = null
  fifo_throughput_scope                    = null
  fifo_topic                               = false
  firehose_failure_feedback_role_arn       = null
  firehose_success_feedback_role_arn       = null
  firehose_success_feedback_sample_rate    = 0
  http_failure_feedback_role_arn           = null
  http_success_feedback_role_arn           = null
  http_success_feedback_sample_rate        = 0
  kms_master_key_id                        = null
  lambda_failure_feedback_role_arn         = null
  lambda_success_feedback_role_arn         = null
  lambda_success_feedback_sample_rate      = 0
  name                                     = "securecare-alarms"
  name_prefix                              = null
  policy = jsonencode({
    Id = "__default_policy_ID"
    Statement = [{
      Action = ["SNS:GetTopicAttributes", "SNS:SetTopicAttributes", "SNS:AddPermission", "SNS:RemovePermission", "SNS:DeleteTopic", "SNS:Subscribe", "SNS:ListSubscriptionsByTopic", "SNS:Publish"]
      Condition = {
        StringEquals = {
          "AWS:SourceOwner" = "199329817097"
        }
      }
      Effect = "Allow"
      Principal = {
        AWS = "*"
      }
      Resource = "arn:aws:sns:eu-west-1:199329817097:securecare-alarms"
      Sid      = "__default_statement_ID"
    }]
    Version = "2008-10-17"
  })
  region                           = "eu-west-1"
  sqs_failure_feedback_role_arn    = null
  sqs_success_feedback_role_arn    = null
  sqs_success_feedback_sample_rate = 0
  tags = {
    ManagedBy = "terraform"
    Phase     = "1"
    Project   = "SecureCare"
  }
  tags_all = {
    ManagedBy = "terraform"
    Phase     = "1"
    Project   = "SecureCare"
  }
  tracing_config = null
}

# __generated__ by Terraform from "paylogistics-web-project-2026"
resource "aws_s3_bucket" "paylogistics_web_project_2026" {
  bucket              = "paylogistics-web-project-2026"
  bucket_namespace    = "global"
  bucket_prefix       = null
  force_destroy       = false
  object_lock_enabled = false
  region              = "eu-west-1"
  tags                = {}
  tags_all            = {}
}

# __generated__ by Terraform from "arn:aws:secretsmanager:eu-west-1:199329817097:secret:securecare/records/internal-token-gP6oU8"
resource "aws_secretsmanager_secret" "records_internal_token" {
  description                    = "Shared token between the API Lambda and the records service (T40, rotated in T105)."
  force_overwrite_replica_secret = null
  kms_key_id                     = null
  name                           = "securecare/records/internal-token"
  name_prefix                    = null
  policy                         = null
  recovery_window_in_days        = null
  region                         = "eu-west-1"
  tags = {
    ManagedBy = "terraform"
    Phase     = "1"
    Project   = "SecureCare"
  }
  tags_all = {
    ManagedBy = "terraform"
    Phase     = "1"
    Project   = "SecureCare"
  }
  type = null
}

# __generated__ by Terraform from "securecare-records"
resource "aws_ecr_repository" "securecare_records" {
  force_delete         = null
  image_tag_mutability = "MUTABLE"
  name                 = "securecare-records"
  region               = "eu-west-1"
  tags = {
    ManagedBy = "terraform"
    Phase     = "1"
    Project   = "SecureCare"
  }
  tags_all = {
    ManagedBy = "terraform"
    Phase     = "1"
    Project   = "SecureCare"
  }
  encryption_configuration {
    encryption_type = "AES256"
    kms_key         = null
  }
  image_scanning_configuration {
    scan_on_push = true
  }
}

# __generated__ by Terraform from "securecare-appointments"
resource "aws_dynamodb_table" "securecare_appointments" {
  billing_mode                = "PAY_PER_REQUEST"
  deletion_protection_enabled = false
  hash_key                    = "appointment_id"
  name                        = "securecare-appointments"
  range_key                   = null
  read_capacity               = 0
  region                      = "eu-west-1"
  restore_backup_arn          = null
  restore_date_time           = null
  restore_source_name         = null
  restore_source_table_arn    = null
  restore_to_latest_time      = null
  stream_enabled              = false
  stream_view_type            = null
  table_class                 = "STANDARD"
  tags                        = {}
  tags_all                    = {}
  write_capacity              = 0
  attribute {
    name = "appointment_id"
    type = "S"
  }
  attribute {
    name = "clinician_id"
    type = "S"
  }
  attribute {
    name = "day"
    type = "S"
  }
  attribute {
    name = "patient_id"
    type = "S"
  }
  attribute {
    name = "startsAt"
    type = "S"
  }
  global_secondary_index {
    name               = "ByDoctor"
    non_key_attributes = []
    projection_type    = "ALL"
    read_capacity      = 0
    write_capacity     = 0
    key_schema {
      attribute_name = "clinician_id"
      key_type       = "HASH"
    }
    key_schema {
      attribute_name = "startsAt"
      key_type       = "RANGE"
    }
  }
  global_secondary_index {
    name               = "ByDay"
    non_key_attributes = []
    projection_type    = "ALL"
    read_capacity      = 0
    write_capacity     = 0
    key_schema {
      attribute_name = "day"
      key_type       = "HASH"
    }
    key_schema {
      attribute_name = "startsAt"
      key_type       = "RANGE"
    }
  }
  global_secondary_index {
    name               = "ByPatient"
    non_key_attributes = []
    projection_type    = "ALL"
    read_capacity      = 0
    write_capacity     = 0
    key_schema {
      attribute_name = "patient_id"
      key_type       = "HASH"
    }
    key_schema {
      attribute_name = "startsAt"
      key_type       = "RANGE"
    }
  }
  point_in_time_recovery {
    enabled                 = true
    recovery_period_in_days = 35
  }
  server_side_encryption {
    enabled     = true
    kms_key_arn = "arn:aws:kms:eu-west-1:199329817097:key/a5a38cac-f23c-4cbc-8524-8b5de906cb82"
  }
  ttl {
    attribute_name = "expires_at"
    enabled        = true
  }
}

# __generated__ by Terraform from "securecare-audit"
resource "aws_dynamodb_table" "securecare_audit" {
  billing_mode                = "PAY_PER_REQUEST"
  deletion_protection_enabled = false
  hash_key                    = "patient_id"
  name                        = "securecare-audit"
  range_key                   = "event_id"
  read_capacity               = 0
  region                      = "eu-west-1"
  restore_backup_arn          = null
  restore_date_time           = null
  restore_source_name         = null
  restore_source_table_arn    = null
  restore_to_latest_time      = null
  stream_enabled              = false
  stream_view_type            = null
  table_class                 = "STANDARD"
  tags = {
    ManagedBy = "terraform"
    Phase     = "1"
    Project   = "SecureCare"
  }
  tags_all = {
    ManagedBy = "terraform"
    Phase     = "1"
    Project   = "SecureCare"
  }
  write_capacity = 0
  attribute {
    name = "day"
    type = "S"
  }
  attribute {
    name = "event_id"
    type = "S"
  }
  attribute {
    name = "patient_id"
    type = "S"
  }
  global_secondary_index {
    name               = "ByDay"
    non_key_attributes = []
    projection_type    = "ALL"
    read_capacity      = 0
    write_capacity     = 0
    key_schema {
      attribute_name = "day"
      key_type       = "HASH"
    }
    key_schema {
      attribute_name = "event_id"
      key_type       = "RANGE"
    }
  }
  point_in_time_recovery {
    enabled                 = true
    recovery_period_in_days = 35
  }
  server_side_encryption {
    enabled     = true
    kms_key_arn = "arn:aws:kms:eu-west-1:199329817097:key/a5a38cac-f23c-4cbc-8524-8b5de906cb82"
  }
  ttl {
    attribute_name = null
    enabled        = false
  }
}

# __generated__ by Terraform from "securecare-quarantine-199329817097"
resource "aws_s3_bucket" "securecare_quarantine" {
  bucket              = "securecare-quarantine-199329817097"
  bucket_namespace    = "global"
  bucket_prefix       = null
  force_destroy       = false
  object_lock_enabled = false
  region              = "eu-west-1"
  tags = {
    ManagedBy = "terraform"
    Phase     = "1"
    Project   = "SecureCare"
    Purpose   = "quarantine"
  }
  tags_all = {
    ManagedBy = "terraform"
    Phase     = "1"
    Project   = "SecureCare"
    Purpose   = "quarantine"
  }
}

# __generated__ by Terraform from "securecare-clean-199329817097"
resource "aws_s3_bucket" "securecare_clean" {
  bucket              = "securecare-clean-199329817097"
  bucket_namespace    = "global"
  bucket_prefix       = null
  force_destroy       = false
  object_lock_enabled = false
  region              = "eu-west-1"
  tags = {
    ManagedBy = "terraform"
    Phase     = "1"
    Project   = "SecureCare"
    Purpose   = "clean"
  }
  tags_all = {
    ManagedBy = "terraform"
    Phase     = "1"
    Project   = "SecureCare"
    Purpose   = "clean"
  }
}

# __generated__ by Terraform from "securecare-uploads-199329817097"
resource "aws_s3_bucket" "securecare_uploads" {
  bucket              = "securecare-uploads-199329817097"
  bucket_namespace    = "global"
  bucket_prefix       = null
  force_destroy       = false
  object_lock_enabled = false
  region              = "eu-west-1"
  tags = {
    ManagedBy = "terraform"
    Phase     = "1"
    Project   = "SecureCare"
    Purpose   = "uploads"
  }
  tags_all = {
    ManagedBy = "terraform"
    Phase     = "1"
    Project   = "SecureCare"
    Purpose   = "uploads"
  }
}
