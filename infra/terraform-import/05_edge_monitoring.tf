import {
  to = aws_api_gateway_rest_api.securecare_api
  id = "h3e3y51de3"
}

import {
  to = aws_cloudfront_distribution.main
  id = "EU8I1IJY0Z7V8"
}

import {
  to = aws_cloudwatch_log_group.aws_lambda_paymentchargeservice
  id = "/aws/lambda/PaymentChargeService"
}

import {
  to = aws_cloudwatch_log_group.aws_lambda_shipmenttrackingservice
  id = "/aws/lambda/ShipmentTrackingService"
}

import {
  to = aws_cloudwatch_log_group.aws_lambda_securecare_appointments
  id = "/aws/lambda/securecare-appointments"
}

import {
  to = aws_cloudwatch_log_group.aws_lambda_securecare_assignments
  id = "/aws/lambda/securecare-assignments"
}

import {
  to = aws_cloudwatch_log_group.aws_lambda_securecare_audit
  id = "/aws/lambda/securecare-audit"
}

import {
  to = aws_cloudwatch_log_group.aws_lambda_securecare_cognito_sync
  id = "/aws/lambda/securecare-cognito-sync"
}

import {
  to = aws_cloudwatch_log_group.aws_lambda_securecare_erase
  id = "/aws/lambda/securecare-erase"
}

import {
  to = aws_cloudwatch_log_group.aws_lambda_securecare_export
  id = "/aws/lambda/securecare-export"
}

import {
  to = aws_cloudwatch_log_group.aws_lambda_securecare_files
  id = "/aws/lambda/securecare-files"
}

import {
  to = aws_cloudwatch_log_group.aws_lambda_securecare_incident
  id = "/aws/lambda/securecare-incident"
}

import {
  to = aws_cloudwatch_log_group.aws_lambda_securecare_patients
  id = "/aws/lambda/securecare-patients"
}

import {
  to = aws_cloudwatch_log_group.aws_lambda_securecare_probe
  id = "/aws/lambda/securecare-probe"
}

import {
  to = aws_cloudwatch_log_group.aws_lambda_securecare_visit_notes
  id = "/aws/lambda/securecare-visit-notes"
}

import {
  to = aws_cloudwatch_log_group.ecs_paylogistics_ecs_task
  id = "/ecs/paylogistics-ecs-task"
}

import {
  to = aws_cloudwatch_log_group.securecare_records
  id = "/securecare/records"
}

import {
  to = aws_cloudwatch_log_group.securecare_scanner
  id = "/securecare/scanner"
}

import {
  to = aws_cloudwatch_metric_alarm.securecare_audit_write_failed
  id = "securecare-audit-write-failed"
}

import {
  to = aws_cloudwatch_metric_alarm.securecare_denied_requests_spike
  id = "securecare-denied-requests-spike"
}

import {
  to = aws_cloudwatch_metric_alarm.securecare_records_dependency_errors
  id = "securecare-records-dependency-errors"
}

import {
  to = aws_cloudwatch_metric_alarm.securecare_scan_backlog
  id = "securecare-scan-backlog"
}

import {
  to = aws_cloudwatch_metric_alarm.securecare_scan_dead_letter
  id = "securecare-scan-dead-letter"
}

import {
  to = aws_cloudwatch_metric_alarm.securecare_scan_failed
  id = "securecare-scan-failed"
}

import {
  to = aws_cloudwatch_metric_alarm.securecare_scan_infected_file
  id = "securecare-scan-infected-file"
}

import {
  to = aws_cloudwatch_event_rule.securecare_alarm_state_alarm
  id = "securecare-alarm-state-alarm"
}
