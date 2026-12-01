resource "aws_s3_bucket_lifecycle_configuration" "existing_buckets_retention" {
  for_each = data.aws_s3_bucket.existing_buckets
  bucket   = each.value.id

  depends_on = [aws_s3_bucket_versioning.existing_buckets_versioning]

  rule {
    id     = "expire-old-noncurrent-versions"
    status = "Enabled"

    filter {}

    noncurrent_version_expiration {
      noncurrent_days = 90
    }
  }
}
