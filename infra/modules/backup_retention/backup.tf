data "aws_s3_bucket" "existing_buckets" {
  for_each = toset([
    "config-bucket-199329817097",
    "paylogistics-web-project-2026",
    "securecare-clean-199329817097",
    "securecare-quarantine-199329817097",
    "securecare-uploads-199329817097"
  ])
  bucket = each.key
}

resource "aws_s3_bucket_versioning" "existing_buckets_versioning" {
  for_each = data.aws_s3_bucket.existing_buckets
  bucket   = each.value.id

  versioning_configuration {
    status = "Enabled"
  }
}

data "aws_dynamodb_table" "existing_tables" {
  for_each = toset([
    "securecare-appointments",
    "securecare-assignments",
    "securecare-audit",
    "securecare-data-requests",
    "securecare-files",
    "securecare-patients",
    "securecare-visit-notes"
  ])
  name = each.key
}

resource "aws_iam_role" "backup_role" {
  name = "project-aws-backup-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action = "sts:AssumeRole"
      Effect = "Allow"
      Principal = {
        Service = "backup.amazonaws.com"
      }
    }]
  })
}

resource "aws_iam_role_policy_attachment" "backup_policy" {
  role       = aws_iam_role.backup_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSBackupServiceRolePolicyForBackup"
}

resource "aws_backup_vault" "project_vault" {
  name = "project-backup-vault"
}

resource "aws_backup_plan" "project_backup_plan" {
  name = "daily-dynamodb-s3-backup-plan"

  rule {
    rule_name         = "daily-backup-rule"
    target_vault_name = aws_backup_vault.project_vault.name
    schedule          = "cron(0 2 * * ? *)"
  }
}

resource "aws_backup_selection" "project_backup_selection" {
  iam_role_arn = aws_backup_role.backup_role.arn
  name         = "dynamodb-and-s3-selection"
  plan_id      = aws_backup_plan.project_backup_plan.id

  resources = concat(
    [for b in data.aws_s3_bucket.existing_buckets : b.arn],
    [for t in data.aws_dynamodb_table.existing_tables : t.arn]
  )
}
