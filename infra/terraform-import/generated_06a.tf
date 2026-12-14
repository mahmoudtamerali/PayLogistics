# __generated__ by Terraform
# Please review these resources and move them into your main configuration files.

# __generated__ by Terraform from "securecare-clean-199329817097"
resource "aws_s3_bucket_ownership_controls" "securecare_clean_199329817097" {
  bucket = "securecare-clean-199329817097"
  region = "eu-west-1"
  rule {
    object_ownership = "BucketOwnerEnforced"
  }
}

# __generated__ by Terraform from "paylogistics-web-project-2026"
resource "aws_s3_bucket_ownership_controls" "paylogistics_web_project_2026" {
  bucket = "paylogistics-web-project-2026"
  region = "eu-west-1"
  rule {
    object_ownership = "BucketOwnerEnforced"
  }
}

# __generated__ by Terraform from "securecare-quarantine-199329817097"
resource "aws_s3_bucket_ownership_controls" "securecare_quarantine_199329817097" {
  bucket = "securecare-quarantine-199329817097"
  region = "eu-west-1"
  rule {
    object_ownership = "BucketOwnerEnforced"
  }
}

# __generated__ by Terraform from "securecare-quarantine-199329817097"
resource "aws_s3_bucket_public_access_block" "securecare_quarantine_199329817097" {
  block_public_acls       = true
  block_public_policy     = true
  bucket                  = "securecare-quarantine-199329817097"
  ignore_public_acls      = true
  region                  = "eu-west-1"
  restrict_public_buckets = true
  skip_destroy            = null
}

# __generated__ by Terraform from "paylogistics-web-project-2026"
resource "aws_s3_bucket_lifecycle_configuration" "paylogistics_web_project_2026" {
  bucket                                 = "paylogistics-web-project-2026"
  region                                 = "eu-west-1"
  transition_default_minimum_object_size = "all_storage_classes_128K"
  rule {
    id     = "expire-old-noncurrent-versions"
    status = "Enabled"
    filter {
      object_size_greater_than = null
      object_size_less_than    = null
      prefix                   = null
    }
    noncurrent_version_expiration {
      newer_noncurrent_versions = null
      noncurrent_days           = 90
    }
  }
}

# __generated__ by Terraform from "securecare-uploads-199329817097"
resource "aws_s3_bucket_lifecycle_configuration" "securecare_uploads_199329817097" {
  bucket                                 = "securecare-uploads-199329817097"
  region                                 = "eu-west-1"
  transition_default_minimum_object_size = "all_storage_classes_128K"
  rule {
    id     = "lab-files-5-years-retention"
    status = "Enabled"
    expiration {
      date                         = null
      days                         = 1825
      expired_object_delete_marker = false
    }
    filter {
      object_size_greater_than = null
      object_size_less_than    = null
      prefix                   = null
    }
    noncurrent_version_expiration {
      newer_noncurrent_versions = null
      noncurrent_days           = 90
    }
  }
}

# __generated__ by Terraform from "paylogistics-web-project-2026"
resource "aws_s3_bucket_policy" "paylogistics_web_project_2026" {
  bucket = "paylogistics-web-project-2026"
  policy = jsonencode({
    Id = "PolicyForCloudFrontPrivateContent"
    Statement = [{
      Action = "s3:GetObject"
      Condition = {
        StringEquals = {
          "AWS:SourceArn" = "arn:aws:cloudfront::199329817097:distribution/EU8I1IJY0Z7V8"
        }
      }
      Effect = "Allow"
      Principal = {
        Service = "cloudfront.amazonaws.com"
      }
      Resource = "arn:aws:s3:::paylogistics-web-project-2026/*"
      Sid      = "AllowCloudFrontServicePrincipal"
    }]
    Version = "2008-10-17"
  })
  region = "eu-west-1"
}

# __generated__ by Terraform from "paylogistics-web-project-2026"
resource "aws_s3_bucket_server_side_encryption_configuration" "paylogistics_web_project_2026" {
  bucket = "paylogistics-web-project-2026"
  region = "eu-west-1"
  rule {
    blocked_encryption_types = ["SSE-C"]
    bucket_key_enabled       = true
    apply_server_side_encryption_by_default {
      kms_master_key_id = null
      sse_algorithm     = "AES256"
    }
  }
}

# __generated__ by Terraform from "securecare-uploads-199329817097"
resource "aws_s3_bucket_cors_configuration" "securecare_uploads_199329817097" {
  bucket = "securecare-uploads-199329817097"
  region = "eu-west-1"
  cors_rule {
    allowed_headers = ["*"]
    allowed_methods = ["HEAD", "PUT"]
    allowed_origins = ["http://localhost:3000", "http://localhost:8080", "https://outship.me"]
    expose_headers  = ["ETag"]
    id              = null
    max_age_seconds = 3000
  }
}

# __generated__ by Terraform from "securecare-clean-199329817097"
resource "aws_s3_bucket_cors_configuration" "securecare_clean_199329817097" {
  bucket = "securecare-clean-199329817097"
  region = "eu-west-1"
  cors_rule {
    allowed_headers = ["*"]
    allowed_methods = ["GET", "HEAD"]
    allowed_origins = ["http://localhost:3000", "http://localhost:8080", "https://outship.me"]
    expose_headers  = ["ETag"]
    id              = null
    max_age_seconds = 3000
  }
}

# __generated__ by Terraform from "securecare-clean-199329817097"
resource "aws_s3_bucket_lifecycle_configuration" "securecare_clean_199329817097" {
  bucket                                 = "securecare-clean-199329817097"
  region                                 = "eu-west-1"
  transition_default_minimum_object_size = "all_storage_classes_128K"
  rule {
    id     = "lab-files-5-years-retention"
    status = "Enabled"
    expiration {
      date                         = null
      days                         = 1825
      expired_object_delete_marker = false
    }
    filter {
      object_size_greater_than = null
      object_size_less_than    = null
      prefix                   = null
    }
    noncurrent_version_expiration {
      newer_noncurrent_versions = null
      noncurrent_days           = 90
    }
  }
}

# __generated__ by Terraform from "securecare-quarantine-199329817097"
resource "aws_s3_bucket_notification" "securecare_quarantine_199329817097" {
  bucket      = "securecare-quarantine-199329817097"
  eventbridge = false
  region      = "eu-west-1"
  lambda_function {
    events              = ["s3:ObjectCreated:*"]
    filter_prefix       = null
    filter_suffix       = null
    id                  = "securecare-verdict-to-lambda"
    lambda_function_arn = "arn:aws:lambda:eu-west-1:199329817097:function:securecare-files"
  }
}

# __generated__ by Terraform from "securecare-uploads-199329817097"
resource "aws_s3_bucket_public_access_block" "securecare_uploads_199329817097" {
  block_public_acls       = true
  block_public_policy     = true
  bucket                  = "securecare-uploads-199329817097"
  ignore_public_acls      = true
  region                  = "eu-west-1"
  restrict_public_buckets = true
  skip_destroy            = null
}

# __generated__ by Terraform from "securecare-uploads-199329817097"
resource "aws_s3_bucket_ownership_controls" "securecare_uploads_199329817097" {
  bucket = "securecare-uploads-199329817097"
  region = "eu-west-1"
  rule {
    object_ownership = "BucketOwnerEnforced"
  }
}

# __generated__ by Terraform from "securecare-clean-199329817097"
resource "aws_s3_bucket_notification" "securecare_clean_199329817097" {
  bucket      = "securecare-clean-199329817097"
  eventbridge = false
  region      = "eu-west-1"
  lambda_function {
    events              = ["s3:ObjectCreated:*"]
    filter_prefix       = null
    filter_suffix       = null
    id                  = "securecare-verdict-to-lambda"
    lambda_function_arn = "arn:aws:lambda:eu-west-1:199329817097:function:securecare-files"
  }
}

# __generated__ by Terraform from "securecare-uploads-199329817097"
resource "aws_s3_bucket_policy" "securecare_uploads_199329817097" {
  bucket = "securecare-uploads-199329817097"
  policy = jsonencode({
    Statement = [{
      Action = "s3:*"
      Condition = {
        Bool = {
          "aws:SecureTransport" = "false"
        }
      }
      Effect    = "Deny"
      Principal = "*"
      Resource  = ["arn:aws:s3:::securecare-uploads-199329817097/*", "arn:aws:s3:::securecare-uploads-199329817097"]
      Sid       = "DenyInsecureTransport"
    }]
    Version = "2012-10-17"
  })
  region = "eu-west-1"
}

# __generated__ by Terraform from "securecare-clean-199329817097"
resource "aws_s3_bucket_policy" "securecare_clean_199329817097" {
  bucket = "securecare-clean-199329817097"
  policy = jsonencode({
    Statement = [{
      Action = "s3:*"
      Condition = {
        Bool = {
          "aws:SecureTransport" = "false"
        }
      }
      Effect    = "Deny"
      Principal = "*"
      Resource  = ["arn:aws:s3:::securecare-clean-199329817097/*", "arn:aws:s3:::securecare-clean-199329817097"]
      Sid       = "DenyInsecureTransport"
    }]
    Version = "2012-10-17"
  })
  region = "eu-west-1"
}

# __generated__ by Terraform from "securecare-clean-199329817097"
resource "aws_s3_bucket_public_access_block" "securecare_clean_199329817097" {
  block_public_acls       = true
  block_public_policy     = true
  bucket                  = "securecare-clean-199329817097"
  ignore_public_acls      = true
  region                  = "eu-west-1"
  restrict_public_buckets = true
  skip_destroy            = null
}

# __generated__ by Terraform from "securecare-clean-199329817097"
resource "aws_s3_bucket_server_side_encryption_configuration" "securecare_clean_199329817097" {
  bucket = "securecare-clean-199329817097"
  region = "eu-west-1"
  rule {
    blocked_encryption_types = ["SSE-C"]
    bucket_key_enabled       = true
    apply_server_side_encryption_by_default {
      kms_master_key_id = "arn:aws:kms:eu-west-1:199329817097:key/a5a38cac-f23c-4cbc-8524-8b5de906cb82"
      sse_algorithm     = "aws:kms"
    }
  }
}

# __generated__ by Terraform from "securecare-uploads-199329817097"
resource "aws_s3_bucket_notification" "securecare_uploads_199329817097" {
  bucket      = "securecare-uploads-199329817097"
  eventbridge = false
  region      = "eu-west-1"
  queue {
    events        = ["s3:ObjectCreated:*"]
    filter_prefix = null
    filter_suffix = null
    id            = "tf-s3-queue-20261110233301044300000001"
    queue_arn     = "arn:aws:sqs:eu-west-1:199329817097:securecare-scan"
  }
}

# __generated__ by Terraform from "securecare-uploads-199329817097"
resource "aws_s3_bucket_versioning" "securecare_uploads_199329817097" {
  bucket = "securecare-uploads-199329817097"
  mfa    = null
  region = "eu-west-1"
  versioning_configuration {
    mfa_delete = "Disabled"
    status     = "Enabled"
  }
}

# __generated__ by Terraform from "paylogistics-web-project-2026"
resource "aws_s3_bucket_public_access_block" "paylogistics_web_project_2026" {
  block_public_acls       = true
  block_public_policy     = true
  bucket                  = "paylogistics-web-project-2026"
  ignore_public_acls      = true
  region                  = "eu-west-1"
  restrict_public_buckets = true
  skip_destroy            = null
}

# __generated__ by Terraform from "securecare-quarantine-199329817097"
resource "aws_s3_bucket_lifecycle_configuration" "securecare_quarantine_199329817097" {
  bucket                                 = "securecare-quarantine-199329817097"
  region                                 = "eu-west-1"
  transition_default_minimum_object_size = "all_storage_classes_128K"
  rule {
    id     = "quarantine-30-days-cleanup"
    status = "Enabled"
    expiration {
      date                         = null
      days                         = 30
      expired_object_delete_marker = false
    }
    filter {
      object_size_greater_than = null
      object_size_less_than    = null
      prefix                   = null
    }
  }
}

# __generated__ by Terraform from "securecare-quarantine-199329817097"
resource "aws_s3_bucket_server_side_encryption_configuration" "securecare_quarantine_199329817097" {
  bucket = "securecare-quarantine-199329817097"
  region = "eu-west-1"
  rule {
    blocked_encryption_types = ["SSE-C"]
    bucket_key_enabled       = true
    apply_server_side_encryption_by_default {
      kms_master_key_id = "arn:aws:kms:eu-west-1:199329817097:key/a5a38cac-f23c-4cbc-8524-8b5de906cb82"
      sse_algorithm     = "aws:kms"
    }
  }
}

# __generated__ by Terraform from "securecare-quarantine-199329817097"
resource "aws_s3_bucket_policy" "securecare_quarantine_199329817097" {
  bucket = "securecare-quarantine-199329817097"
  policy = jsonencode({
    Statement = [{
      Action = "s3:*"
      Condition = {
        Bool = {
          "aws:SecureTransport" = "false"
        }
      }
      Effect    = "Deny"
      Principal = "*"
      Resource  = ["arn:aws:s3:::securecare-quarantine-199329817097/*", "arn:aws:s3:::securecare-quarantine-199329817097"]
      Sid       = "DenyInsecureTransport"
    }]
    Version = "2012-10-17"
  })
  region = "eu-west-1"
}

# __generated__ by Terraform from "securecare-quarantine-199329817097"
resource "aws_s3_bucket_versioning" "securecare_quarantine_199329817097" {
  bucket = "securecare-quarantine-199329817097"
  mfa    = null
  region = "eu-west-1"
  versioning_configuration {
    mfa_delete = "Disabled"
    status     = "Enabled"
  }
}

# __generated__ by Terraform from "securecare-uploads-199329817097"
resource "aws_s3_bucket_server_side_encryption_configuration" "securecare_uploads_199329817097" {
  bucket = "securecare-uploads-199329817097"
  region = "eu-west-1"
  rule {
    blocked_encryption_types = ["SSE-C"]
    bucket_key_enabled       = true
    apply_server_side_encryption_by_default {
      kms_master_key_id = "arn:aws:kms:eu-west-1:199329817097:key/a5a38cac-f23c-4cbc-8524-8b5de906cb82"
      sse_algorithm     = "aws:kms"
    }
  }
}

# __generated__ by Terraform from "securecare-clean-199329817097"
resource "aws_s3_bucket_versioning" "securecare_clean_199329817097" {
  bucket = "securecare-clean-199329817097"
  mfa    = null
  region = "eu-west-1"
  versioning_configuration {
    mfa_delete = "Disabled"
    status     = "Enabled"
  }
}

# __generated__ by Terraform from "paylogistics-web-project-2026"
resource "aws_s3_bucket_versioning" "paylogistics_web_project_2026" {
  bucket = "paylogistics-web-project-2026"
  mfa    = null
  region = "eu-west-1"
  versioning_configuration {
    mfa_delete = "Disabled"
    status     = "Enabled"
  }
}
