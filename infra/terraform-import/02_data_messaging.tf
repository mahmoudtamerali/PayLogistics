import {
  to = aws_s3_bucket.paylogistics_web_project_2026
  id = "paylogistics-web-project-2026"
}

import {
  to = aws_s3_bucket.securecare_clean
  id = "securecare-clean-199329817097"
}

import {
  to = aws_s3_bucket.securecare_quarantine
  id = "securecare-quarantine-199329817097"
}

import {
  to = aws_s3_bucket.securecare_uploads
  id = "securecare-uploads-199329817097"
}

import {
  to = aws_dynamodb_table.securecare_appointments
  id = "securecare-appointments"
}

import {
  to = aws_dynamodb_table.securecare_assignments
  id = "securecare-assignments"
}

import {
  to = aws_dynamodb_table.securecare_audit
  id = "securecare-audit"
}

import {
  to = aws_dynamodb_table.securecare_data_requests
  id = "securecare-data-requests"
}

import {
  to = aws_dynamodb_table.securecare_files
  id = "securecare-files"
}

import {
  to = aws_dynamodb_table.securecare_patients
  id = "securecare-patients"
}

import {
  to = aws_dynamodb_table.securecare_visit_notes
  id = "securecare-visit-notes"
}

import {
  to = aws_sqs_queue.securecare_scan
  id = "https://sqs.eu-west-1.amazonaws.com/199329817097/securecare-scan"
}

import {
  to = aws_sqs_queue.securecare_scan_dlq
  id = "https://sqs.eu-west-1.amazonaws.com/199329817097/securecare-scan-dlq"
}

import {
  to = aws_sns_topic.securecare_alarms
  id = "arn:aws:sns:eu-west-1:199329817097:securecare-alarms"
}

import {
  to = aws_secretsmanager_secret.records_internal_token
  id = "arn:aws:secretsmanager:eu-west-1:199329817097:secret:securecare/records/internal-token-gP6oU8"
}

import {
  to = aws_ecr_repository.paylogistics_app
  id = "paylogistics-app"
}

import {
  to = aws_ecr_repository.securecare_scanner
  id = "securecare-scanner"
}

import {
  to = aws_ecr_repository.securecare_records
  id = "securecare-records"
}

import {
  to = aws_ecr_repository.securecare_xray_daemon
  id = "securecare-xray-daemon"
}
