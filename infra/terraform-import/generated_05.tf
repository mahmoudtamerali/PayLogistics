# __generated__ by Terraform
# Please review these resources and move them into your main configuration files.

# __generated__ by Terraform
resource "aws_cloudwatch_metric_alarm" "securecare_scan_dead_letter" {
  actions_enabled     = true
  alarm_actions       = ["arn:aws:sns:eu-west-1:199329817097:securecare-alarms"]
  alarm_description   = "A scan message failed three times and is in the dead-letter queue. The file is still in uploads."
  alarm_name          = "securecare-scan-dead-letter"
  comparison_operator = "GreaterThanThreshold"
  dimensions = {
    QueueName = "securecare-scan-dlq"
  }
  evaluate_low_sample_count_percentiles = null
  evaluation_periods                    = 1
  extended_statistic                    = null
  insufficient_data_actions             = []
  metric_name                           = "ApproximateNumberOfMessagesVisible"
  namespace                             = "AWS/SQS"
  ok_actions                            = []
  period                                = 300
  region                                = "eu-west-1"
  statistic                             = "Maximum"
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
  threshold           = 0
  threshold_metric_id = null
  treat_missing_data  = "notBreaching"
  unit                = null
}

# __generated__ by Terraform from "/aws/lambda/securecare-export"
resource "aws_cloudwatch_log_group" "aws_lambda_securecare_export" {
  deletion_protection_enabled = false
  kms_key_id                  = null
  log_group_class             = "STANDARD"
  name                        = "/aws/lambda/securecare-export"
  name_prefix                 = null
  region                      = "eu-west-1"
  retention_in_days           = 90
  skip_destroy                = false
  tags                        = {}
  tags_all                    = {}
}

# __generated__ by Terraform from "/aws/lambda/securecare-assignments"
resource "aws_cloudwatch_log_group" "aws_lambda_securecare_assignments" {
  deletion_protection_enabled = false
  kms_key_id                  = null
  log_group_class             = "STANDARD"
  name                        = "/aws/lambda/securecare-assignments"
  name_prefix                 = null
  region                      = "eu-west-1"
  retention_in_days           = 90
  skip_destroy                = false
  tags                        = {}
  tags_all                    = {}
}

# __generated__ by Terraform from "securecare-alarm-state-alarm"
resource "aws_cloudwatch_event_rule" "securecare_alarm_state_alarm" {
  description    = "Alarms of this project that move to ALARM"
  event_bus_name = "default"
  event_pattern = jsonencode({
    detail = {
      alarmName = [{
        prefix = "securecare-"
      }]
      state = {
        value = ["ALARM"]
      }
    }
    detail-type = ["CloudWatch Alarm State Change"]
    source      = ["aws.cloudwatch"]
  })
  force_destroy       = false
  name                = "securecare-alarm-state-alarm"
  name_prefix         = null
  region              = "eu-west-1"
  role_arn            = null
  schedule_expression = null
  state               = "ENABLED"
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
}

# __generated__ by Terraform
resource "aws_cloudwatch_metric_alarm" "securecare_audit_write_failed" {
  actions_enabled     = true
  alarm_actions       = ["arn:aws:sns:eu-west-1:199329817097:securecare-alarms"]
  alarm_description   = "The records service could not write an audit entry, so it refused the action. Check the audit table and the task role."
  alarm_name          = "securecare-audit-write-failed"
  comparison_operator = "GreaterThanOrEqualToThreshold"
  dimensions = {
    Service = "records-service"
  }
  evaluate_low_sample_count_percentiles = null
  evaluation_periods                    = 1
  extended_statistic                    = null
  insufficient_data_actions             = []
  metric_name                           = "AuditWriteFailures"
  namespace                             = "SecureCare/Records"
  ok_actions                            = []
  period                                = 300
  region                                = "eu-west-1"
  statistic                             = "Sum"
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
  threshold           = 1
  threshold_metric_id = null
  treat_missing_data  = "notBreaching"
  unit                = null
}

# __generated__ by Terraform
resource "aws_api_gateway_rest_api" "securecare_api" {
  api_key_source               = "HEADER"
  binary_media_types           = []
  body                         = null
  description                  = "SecureCare authenticated healthcare API. API Gateway Cognito authorizer validates identity using the securecare-cognito User Pool authorizer; use a Cognito ID token in Authorization with no OAuth scopes. Cognito groups are patient, doctor, staff, and admin. Fine-grained RBAC, patient ownership, assignment checks, field-level rules, and PHI policy remain enforced inside each Lambda; request values never grant access. This Regional REST API in eu-west-1 defines 22 business methods and unauthenticated mock OPTIONS methods. Export/erasure requests persist tracking records; 202 is valid only when asynchronous SQS processing is deployed. Cross-origin CORS is configured for https://outship.me. To use a frontend subdomain such as https://app.outship.me, replace the allowed origin consistently in every OPTIONS mock response and DEFAULT_4XX/DEFAULT_5XX gateway response, and configure the matching API Gateway custom domain/base-path mapping and TLS certificate plus the CloudFront origin/behavior as applicable. If CloudFront serves both the frontend and /api/* from the same origin, remove cross-origin CORS headers; keep OPTIONS only if required by routing. Lambda proxy handlers must return matching Access-Control-Allow-Origin and Vary: Origin headers for cross-origin responses."
  disable_execute_api_endpoint = false
  endpoint_access_mode         = null
  fail_on_warnings             = null
  minimum_compression_size     = null
  name                         = "securecare-api"
  parameters                   = null
  policy                       = null
  put_rest_api_mode            = "overwrite"
  region                       = "eu-west-1"
  security_policy              = "TLS_1_0"
  tags                         = {}
  tags_all                     = {}
  endpoint_configuration {
    ip_address_type  = "ipv4"
    types            = ["REGIONAL"]
  }
}

# __generated__ by Terraform from "/aws/lambda/securecare-audit"
resource "aws_cloudwatch_log_group" "aws_lambda_securecare_audit" {
  deletion_protection_enabled = false
  kms_key_id                  = null
  log_group_class             = "STANDARD"
  name                        = "/aws/lambda/securecare-audit"
  name_prefix                 = null
  region                      = "eu-west-1"
  retention_in_days           = 90
  skip_destroy                = false
  tags                        = {}
  tags_all                    = {}
}

# __generated__ by Terraform
resource "aws_cloudwatch_metric_alarm" "securecare_records_dependency_errors" {
  actions_enabled     = true
  alarm_actions       = ["arn:aws:sns:eu-west-1:199329817097:securecare-alarms"]
  alarm_description   = "The records service got errors from DynamoDB (throttling, permissions or outage)."
  alarm_name          = "securecare-records-dependency-errors"
  comparison_operator = "GreaterThanOrEqualToThreshold"
  dimensions = {
    Service = "records-service"
  }
  evaluate_low_sample_count_percentiles = null
  evaluation_periods                    = 1
  extended_statistic                    = null
  insufficient_data_actions             = []
  metric_name                           = "AwsErrors"
  namespace                             = "SecureCare/Records"
  ok_actions                            = []
  period                                = 300
  region                                = "eu-west-1"
  statistic                             = "Sum"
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
  threshold           = 1
  threshold_metric_id = null
  treat_missing_data  = "notBreaching"
  unit                = null
}

# __generated__ by Terraform from "/aws/lambda/securecare-visit-notes"
resource "aws_cloudwatch_log_group" "aws_lambda_securecare_visit_notes" {
  deletion_protection_enabled = false
  kms_key_id                  = null
  log_group_class             = "STANDARD"
  name                        = "/aws/lambda/securecare-visit-notes"
  name_prefix                 = null
  region                      = "eu-west-1"
  retention_in_days           = 90
  skip_destroy                = false
  tags                        = {}
  tags_all                    = {}
}

# __generated__ by Terraform
resource "aws_cloudwatch_metric_alarm" "securecare_denied_requests_spike" {
  actions_enabled     = true
  alarm_actions       = ["arn:aws:sns:eu-west-1:199329817097:securecare-alarms"]
  alarm_description   = "Many denied or unauthenticated requests to the records service in 5 minutes. Look at the request ids in the logs."
  alarm_name          = "securecare-denied-requests-spike"
  comparison_operator = "GreaterThanOrEqualToThreshold"
  dimensions = {
    Service = "records-service"
  }
  evaluate_low_sample_count_percentiles = null
  evaluation_periods                    = 1
  extended_statistic                    = null
  insufficient_data_actions             = []
  metric_name                           = "DeniedRequests"
  namespace                             = "SecureCare/Records"
  ok_actions                            = []
  period                                = 300
  region                                = "eu-west-1"
  statistic                             = "Sum"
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
  threshold           = 10
  threshold_metric_id = null
  treat_missing_data  = "notBreaching"
  unit                = null
}

# __generated__ by Terraform
resource "aws_cloudwatch_metric_alarm" "securecare_scan_backlog" {
  actions_enabled     = true
  alarm_actions       = ["arn:aws:sns:eu-west-1:199329817097:securecare-alarms"]
  alarm_description   = "Uploads are waiting too long for a scan. Is the scanner task running?"
  alarm_name          = "securecare-scan-backlog"
  comparison_operator = "GreaterThanThreshold"
  dimensions = {
    QueueName = "securecare-scan"
  }
  evaluate_low_sample_count_percentiles = null
  evaluation_periods                    = 1
  extended_statistic                    = null
  insufficient_data_actions             = []
  metric_name                           = "ApproximateAgeOfOldestMessage"
  namespace                             = "AWS/SQS"
  ok_actions                            = []
  period                                = 300
  region                                = "eu-west-1"
  statistic                             = "Maximum"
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
  threshold           = 900
  threshold_metric_id = null
  treat_missing_data  = "notBreaching"
  unit                = null
}

# __generated__ by Terraform from "/aws/lambda/securecare-probe"
resource "aws_cloudwatch_log_group" "aws_lambda_securecare_probe" {
  deletion_protection_enabled = false
  kms_key_id                  = null
  log_group_class             = "STANDARD"
  name                        = "/aws/lambda/securecare-probe"
  name_prefix                 = null
  region                      = "eu-west-1"
  retention_in_days           = 0
  skip_destroy                = false
  tags                        = {}
  tags_all                    = {}
}

# __generated__ by Terraform
resource "aws_cloudwatch_metric_alarm" "securecare_scan_infected_file" {
  actions_enabled     = true
  alarm_actions       = ["arn:aws:sns:eu-west-1:199329817097:securecare-alarms"]
  alarm_description   = "A scan found malware and the file went to quarantine. Review the quarantine bucket and who uploaded it."
  alarm_name          = "securecare-scan-infected-file"
  comparison_operator = "GreaterThanOrEqualToThreshold"
  dimensions = {
    Service = "scanner"
  }
  evaluate_low_sample_count_percentiles = null
  evaluation_periods                    = 1
  extended_statistic                    = null
  insufficient_data_actions             = []
  metric_name                           = "ScansInfected"
  namespace                             = "SecureCare/Scanner"
  ok_actions                            = []
  period                                = 300
  region                                = "eu-west-1"
  statistic                             = "Sum"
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
  threshold           = 1
  threshold_metric_id = null
  treat_missing_data  = "notBreaching"
  unit                = null
}

# __generated__ by Terraform from "/aws/lambda/securecare-patients"
resource "aws_cloudwatch_log_group" "aws_lambda_securecare_patients" {
  deletion_protection_enabled = false
  kms_key_id                  = null
  log_group_class             = "STANDARD"
  name                        = "/aws/lambda/securecare-patients"
  name_prefix                 = null
  region                      = "eu-west-1"
  retention_in_days           = 90
  skip_destroy                = false
  tags                        = {}
  tags_all                    = {}
}

# __generated__ by Terraform from "/aws/lambda/securecare-incident"
resource "aws_cloudwatch_log_group" "aws_lambda_securecare_incident" {
  deletion_protection_enabled = false
  kms_key_id                  = null
  log_group_class             = "STANDARD"
  name                        = "/aws/lambda/securecare-incident"
  name_prefix                 = null
  region                      = "eu-west-1"
  retention_in_days           = 90
  skip_destroy                = false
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
}

# __generated__ by Terraform from "/aws/lambda/PaymentChargeService"
resource "aws_cloudwatch_log_group" "aws_lambda_paymentchargeservice" {
  deletion_protection_enabled = false
  kms_key_id                  = null
  log_group_class             = "STANDARD"
  name                        = "/aws/lambda/PaymentChargeService"
  name_prefix                 = null
  region                      = "eu-west-1"
  retention_in_days           = 0
  skip_destroy                = false
  tags                        = {}
  tags_all                    = {}
}

# __generated__ by Terraform from "/securecare/scanner"
resource "aws_cloudwatch_log_group" "securecare_scanner" {
  deletion_protection_enabled = false
  kms_key_id                  = null
  log_group_class             = "STANDARD"
  name                        = "/securecare/scanner"
  name_prefix                 = null
  region                      = "eu-west-1"
  retention_in_days           = 90
  skip_destroy                = false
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
}

# __generated__ by Terraform from "/aws/lambda/ShipmentTrackingService"
resource "aws_cloudwatch_log_group" "aws_lambda_shipmenttrackingservice" {
  deletion_protection_enabled = false
  kms_key_id                  = null
  log_group_class             = "STANDARD"
  name                        = "/aws/lambda/ShipmentTrackingService"
  name_prefix                 = null
  region                      = "eu-west-1"
  retention_in_days           = 0
  skip_destroy                = false
  tags                        = {}
  tags_all                    = {}
}

# __generated__ by Terraform from "EU8I1IJY0Z7V8"
resource "aws_cloudfront_distribution" "main" {
  aliases                         = ["*.outship.me", "outship.me"]
  anycast_ip_list_id              = null
  comment                         = "CloudFront of the Project"
  continuous_deployment_policy_id = null
  default_root_object             = "index.html"
  enabled                         = true
  http_version                    = "http2"
  is_ipv6_enabled                 = true
  price_class                     = "PriceClass_All"
  retain_on_delete                = false
  staging                         = false
  tags = {
    Name = "paylogistics-dist"
  }
  tags_all = {
    Name = "paylogistics-dist"
  }
  wait_for_deployment = true
  web_acl_id          = "arn:aws:wafv2:us-east-1:199329817097:global/webacl/SecureCare-WAF/601632d7-0f21-4a55-ade0-1a536084b11f"
  default_cache_behavior {
    allowed_methods            = ["GET", "HEAD"]
    cache_policy_id            = "658327ea-f89d-4fab-a63d-7e88639e58f6"
    cached_methods             = ["GET", "HEAD"]
    compress                   = true
    default_ttl                = 0
    field_level_encryption_id  = null
    max_ttl                    = 0
    min_ttl                    = 0
    origin_request_policy_id   = null
    realtime_log_config_arn    = null
    response_headers_policy_id = "6c6d2b01-10df-4c70-b867-a40b3292dbb7"
    smooth_streaming           = false
    target_origin_id           = "paylogistics-web-project-2026.s3.eu-west-1.amazonaws.com-mvw74dsrbnh"
    trusted_key_groups         = []
    trusted_signers            = []
    viewer_protocol_policy     = "redirect-to-https"
    grpc_config {
      enabled = false
    }
  }
  ordered_cache_behavior {
    allowed_methods            = ["DELETE", "GET", "HEAD", "OPTIONS", "PATCH", "POST", "PUT"]
    cache_policy_id            = "4135ea2d-6df8-44a3-9df3-4b5a84be39ad"
    cached_methods             = ["GET", "HEAD"]
    compress                   = true
    default_ttl                = 0
    field_level_encryption_id  = null
    max_ttl                    = 0
    min_ttl                    = 0
    origin_request_policy_id   = "b689b0a8-53d0-40ab-baf2-68738e2966ac"
    path_pattern               = "/api/*"
    realtime_log_config_arn    = null
    response_headers_policy_id = "6c6d2b01-10df-4c70-b867-a40b3292dbb7"
    smooth_streaming           = false
    target_origin_id           = "80eoy1uwqk.execute-api.eu-west-1.amazonaws.com"
    trusted_key_groups         = []
    trusted_signers            = []
    viewer_protocol_policy     = "redirect-to-https"
    grpc_config {
      enabled = false
    }
  }
  origin {
    connection_attempts         = 3
    connection_timeout          = 10
    domain_name                 = "h3e3y51de3.execute-api.eu-west-1.amazonaws.com"
    origin_access_control_id    = null
    origin_id                   = "80eoy1uwqk.execute-api.eu-west-1.amazonaws.com"
    origin_path                 = "/dev"
    response_completion_timeout = 0
    custom_header {
      name  = "X-SecureCare-Origin"
      value = "Sec@r3T0k3n99!"
    }
    custom_origin_config {
      http_port                = 80
      https_port               = 443
      ip_address_type          = "ipv4"
      origin_keepalive_timeout = 5
      origin_protocol_policy   = "https-only"
      origin_read_timeout      = 30
      origin_ssl_protocols     = ["TLSv1.2"]
    }
  }
  origin {
    connection_attempts         = 3
    connection_timeout          = 10
    domain_name                 = "paylogistics-web-project-2026.s3.eu-west-1.amazonaws.com"
    origin_access_control_id    = "E3Q38QBU0IU3I6"
    origin_id                   = "paylogistics-web-project-2026.s3.eu-west-1.amazonaws.com-mvw74dsrbnh"
    origin_path                 = null
    response_completion_timeout = 0
  }
  restrictions {
    geo_restriction {
      locations        = []
      restriction_type = "none"
    }
  }
  viewer_certificate {
    acm_certificate_arn            = "arn:aws:acm:us-east-1:199329817097:certificate/96d4616a-be7c-4d8c-a485-c298fd790df5"
    cloudfront_default_certificate = false
    iam_certificate_id             = null
    minimum_protocol_version       = "TLSv1.2_2021"
    ssl_support_method             = "sni-only"
  }
}

# __generated__ by Terraform from "/aws/lambda/securecare-files"
resource "aws_cloudwatch_log_group" "aws_lambda_securecare_files" {
  deletion_protection_enabled = false
  kms_key_id                  = null
  log_group_class             = "STANDARD"
  name                        = "/aws/lambda/securecare-files"
  name_prefix                 = null
  region                      = "eu-west-1"
  retention_in_days           = 90
  skip_destroy                = false
  tags                        = {}
  tags_all                    = {}
}

# __generated__ by Terraform from "/securecare/records"
resource "aws_cloudwatch_log_group" "securecare_records" {
  deletion_protection_enabled = false
  kms_key_id                  = null
  log_group_class             = "STANDARD"
  name                        = "/securecare/records"
  name_prefix                 = null
  region                      = "eu-west-1"
  retention_in_days           = 90
  skip_destroy                = false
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
}

# __generated__ by Terraform from "/aws/lambda/securecare-cognito-sync"
resource "aws_cloudwatch_log_group" "aws_lambda_securecare_cognito_sync" {
  deletion_protection_enabled = false
  kms_key_id                  = null
  log_group_class             = "STANDARD"
  name                        = "/aws/lambda/securecare-cognito-sync"
  name_prefix                 = null
  region                      = "eu-west-1"
  retention_in_days           = 0
  skip_destroy                = false
  tags                        = {}
  tags_all                    = {}
}

# __generated__ by Terraform from "/aws/lambda/securecare-appointments"
resource "aws_cloudwatch_log_group" "aws_lambda_securecare_appointments" {
  deletion_protection_enabled = false
  kms_key_id                  = null
  log_group_class             = "STANDARD"
  name                        = "/aws/lambda/securecare-appointments"
  name_prefix                 = null
  region                      = "eu-west-1"
  retention_in_days           = 90
  skip_destroy                = false
  tags                        = {}
  tags_all                    = {}
}

# __generated__ by Terraform from "/ecs/paylogistics-ecs-task"
resource "aws_cloudwatch_log_group" "ecs_paylogistics_ecs_task" {
  deletion_protection_enabled = false
  kms_key_id                  = null
  log_group_class             = "STANDARD"
  name                        = "/ecs/paylogistics-ecs-task"
  name_prefix                 = null
  region                      = "eu-west-1"
  retention_in_days           = 7
  skip_destroy                = false
  tags = {
    Name = "paylogistics-ecs-task-log-group"
  }
  tags_all = {
    Name = "paylogistics-ecs-task-log-group"
  }
}

# __generated__ by Terraform from "/aws/lambda/securecare-erase"
resource "aws_cloudwatch_log_group" "aws_lambda_securecare_erase" {
  deletion_protection_enabled = false
  kms_key_id                  = null
  log_group_class             = "STANDARD"
  name                        = "/aws/lambda/securecare-erase"
  name_prefix                 = null
  region                      = "eu-west-1"
  retention_in_days           = 90
  skip_destroy                = false
  tags                        = {}
  tags_all                    = {}
}

# __generated__ by Terraform
resource "aws_cloudwatch_metric_alarm" "securecare_scan_failed" {
  actions_enabled     = true
  alarm_actions       = ["arn:aws:sns:eu-west-1:199329817097:securecare-alarms"]
  alarm_description   = "The scanner could not reach a verdict (clamd down, S3 or queue error). Files stay in uploads and are retried."
  alarm_name          = "securecare-scan-failed"
  comparison_operator = "GreaterThanOrEqualToThreshold"
  dimensions = {
    Service = "scanner"
  }
  evaluate_low_sample_count_percentiles = null
  evaluation_periods                    = 1
  extended_statistic                    = null
  insufficient_data_actions             = []
  metric_name                           = "ScansFailed"
  namespace                             = "SecureCare/Scanner"
  ok_actions                            = []
  period                                = 300
  region                                = "eu-west-1"
  statistic                             = "Sum"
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
  threshold           = 1
  threshold_metric_id = null
  treat_missing_data  = "notBreaching"
  unit                = null
}
