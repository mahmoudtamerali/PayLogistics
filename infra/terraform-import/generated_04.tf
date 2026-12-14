# __generated__ by Terraform
# Please review these resources and move them into your main configuration files.

# __generated__ by Terraform from "paylogistics-ecs-cluster"
resource "aws_ecs_cluster" "paylogistics_ecs_cluster" {
  name   = "paylogistics-ecs-cluster"
  region = "eu-west-1"
  tags = {
    Name = "paylogistics-ecs-cluster"
  }
  tags_all = {
    Name = "paylogistics-ecs-cluster"
  }
  setting {
    name  = "containerInsights"
    value = "disabled"
  }
}

# __generated__ by Terraform
resource "aws_lb_target_group" "paylogistics_alb_tg" {
  connection_termination             = null
  deregistration_delay               = "300"
  ip_address_type                    = "ipv4"
  lambda_multi_value_headers_enabled = null
  load_balancing_algorithm_type      = "round_robin"
  load_balancing_anomaly_mitigation  = "off"
  load_balancing_cross_zone_enabled  = "use_load_balancer_configuration"
  name                               = "paylogistics-alb-tg"
  name_prefix                        = null
  port                               = 80
  preserve_client_ip                 = null
  protocol                           = "HTTP"
  protocol_version                   = "HTTP1"
  proxy_protocol_v2                  = null
  region                             = "eu-west-1"
  slow_start                         = 0
  tags = {
    Name = "paylogistics-alb-tg"
  }
  tags_all = {
    Name = "paylogistics-alb-tg"
  }
  target_type         = "ip"
  vpc_id              = "vpc-02e028561f9d49430"
  health_check {
    enabled             = true
    healthy_threshold   = 2
    interval            = 30
    matcher             = "200"
    path                = "/"
    port                = "traffic-port"
    protocol            = "HTTP"
    timeout             = 5
    unhealthy_threshold = 3
  }
  stickiness {
    cookie_duration = 86400
    cookie_name     = null
    enabled         = false
    type            = "lb_cookie"
  }
  target_group_health {
    dns_failover {
      minimum_healthy_targets_count      = "1"
      minimum_healthy_targets_percentage = "off"
    }
    unhealthy_state_routing {
      minimum_healthy_targets_count      = 1
      minimum_healthy_targets_percentage = "off"
    }
  }
}

# __generated__ by Terraform
resource "aws_lambda_function" "securecare_erase" {
  filename = "placeholder.zip"
  architectures                      = ["arm64"]
  code_sha256                        = "ZJK20EH126Kn4RQ5bk/q7GJLGDV4BedVZssweQTzbpg="
  code_signing_config_arn            = null
  description                        = "An Amazon Kinesis Analytics record pre-processor that receives Kinesis Producer Library (KPL) aggregates of JSON or CSV records as input and returns de-aggregated  records with a processing status."
  function_name                      = "securecare-erase"
  handler                            = "handlers.erase_data.handler"
  kms_key_arn                        = null
  layers                             = []
  memory_size                        = 512
  package_type                       = "Zip"
  publish                            = null
  publish_to                         = null
  region                             = "eu-west-1"
  replace_security_groups_on_destroy = null
  replacement_security_group_ids     = null
  reserved_concurrent_executions     = -1
  role                               = "arn:aws:iam::199329817097:role/securecare-erase-role"
  runtime                            = "python3.12"
  skip_destroy                       = false
  source_code_hash                   = null
  source_kms_key_arn                 = null
  tags = {
    "lambda-console:blueprint" = "kinesis-analytics-process-kpl-record"
  }
  tags_all = {
    "lambda-console:blueprint" = "kinesis-analytics-process-kpl-record"
  }
  timeout                              = 360
  use_resource_timeout_for_propagation = null
  environment {
    variables = {
      ALLOWED_ORIGIN = "https://outship.me"
      AUDIT_TABLE    = "securecare-audit"
      REQUESTS_TABLE = "securecare-data-requests"
    }
  }
  ephemeral_storage {
    size = 512
  }
  logging_config {
    application_log_level = null
    log_format            = "Text"
    log_group             = "/aws/lambda/securecare-erase"
    system_log_level      = null
  }
  tracing_config {
    mode = "PassThrough"
  }
  lifecycle {
    ignore_changes = [filename, source_code_hash]
  }
}

# __generated__ by Terraform
resource "aws_lambda_function" "securecare_export" {
  filename = "placeholder.zip"
  architectures                      = ["arm64"]
  code_sha256                        = "ZJK20EH126Kn4RQ5bk/q7GJLGDV4BedVZssweQTzbpg="
  code_signing_config_arn            = null
  description                        = "An Amazon Kinesis Analytics record pre-processor that receives Kinesis Producer Library (KPL) aggregates of JSON or CSV records as input and returns de-aggregated  records with a processing status."
  function_name                      = "securecare-export"
  handler                            = "handlers.export_data.handler"
  kms_key_arn                        = null
  layers                             = []
  memory_size                        = 512
  package_type                       = "Zip"
  publish                            = null
  publish_to                         = null
  region                             = "eu-west-1"
  replace_security_groups_on_destroy = null
  replacement_security_group_ids     = null
  reserved_concurrent_executions     = -1
  role                               = "arn:aws:iam::199329817097:role/securecare-export-role"
  runtime                            = "python3.12"
  skip_destroy                       = false
  source_code_hash                   = null
  source_kms_key_arn                 = null
  tags = {
    "lambda-console:blueprint" = "kinesis-analytics-process-kpl-record"
  }
  tags_all = {
    "lambda-console:blueprint" = "kinesis-analytics-process-kpl-record"
  }
  timeout                              = 60
  use_resource_timeout_for_propagation = null
  environment {
    variables = {
      ALLOWED_ORIGIN     = "https://outship.me"
      APPOINTMENTS_TABLE = "securecare-appointments"
      AUDIT_TABLE        = "securecare-audit"
      FILES_TABLE        = "securecare-files"
      PATIENTS_TABLE     = "securecare-patients"
      REQUESTS_TABLE     = "securecare-data-requests"
      VISIT_NOTES_TABLE  = "securecare-visit-notes"
    }
  }
  ephemeral_storage {
    size = 512
  }
  logging_config {
    application_log_level = null
    log_format            = "Text"
    log_group             = "/aws/lambda/securecare-export"
    system_log_level      = null
  }
  tracing_config {
    mode = "PassThrough"
  }
  lifecycle {
    ignore_changes = [filename, source_code_hash]
  }
}

# __generated__ by Terraform
resource "aws_lambda_function" "securecare_audit" {
  filename = "placeholder.zip"
  architectures                      = ["arm64"]
  code_sha256                        = "ZJK20EH126Kn4RQ5bk/q7GJLGDV4BedVZssweQTzbpg="
  code_signing_config_arn            = null
  description                        = "An Amazon Kinesis Analytics record pre-processor that receives Kinesis Producer Library (KPL) aggregates of JSON or CSV records as input and returns de-aggregated  records with a processing status."
  function_name                      = "securecare-audit"
  handler                            = "handlers.audit_log.handler"
  kms_key_arn                        = null
  layers                             = []
  memory_size                        = 256
  package_type                       = "Zip"
  publish                            = null
  publish_to                         = null
  region                             = "eu-west-1"
  replace_security_groups_on_destroy = null
  replacement_security_group_ids     = null
  reserved_concurrent_executions     = -1
  role                               = "arn:aws:iam::199329817097:role/securecare-audit-role"
  runtime                            = "python3.12"
  skip_destroy                       = false
  source_code_hash                   = null
  source_kms_key_arn                 = null
  tags = {
    "lambda-console:blueprint" = "kinesis-analytics-process-kpl-record"
  }
  tags_all = {
    "lambda-console:blueprint" = "kinesis-analytics-process-kpl-record"
  }
  timeout                              = 15
  use_resource_timeout_for_propagation = null
  environment {
    variables = {
      ALLOWED_ORIGIN         = "https://outship.me"
      AUDIT_TABLE            = "securecare-audit"
      CURSOR_HMAC_SECRET_ARN = "arn:aws:secretsmanager:eu-west-1:199329817097:secret:securecare/records/internal-token-gP6oU8"
    }
  }
  ephemeral_storage {
    size = 512
  }
  logging_config {
    application_log_level = null
    log_format            = "Text"
    log_group             = "/aws/lambda/securecare-audit"
    system_log_level      = null
  }
  tracing_config {
    mode = "PassThrough"
  }
  lifecycle {
    ignore_changes = [filename, source_code_hash]
  }
}

# __generated__ by Terraform from "securecare"
resource "aws_ecs_cluster" "securecare" {
  name   = "securecare"
  region = "eu-west-1"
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
  setting {
    name  = "containerInsights"
    value = "disabled"
  }
}

# __generated__ by Terraform
resource "aws_lb_listener" "paylogistics" {
  alpn_policy                                                           = null
  certificate_arn                                                       = null
  load_balancer_arn                                                     = "arn:aws:elasticloadbalancing:eu-west-1:199329817097:loadbalancer/app/paylogistics-alb/c4d406cdc9d279a5"
  port                                                                  = 80
  protocol                                                              = "HTTP"
  region                                                                = "eu-west-1"
  routing_http_request_x_amzn_mtls_clientcert_header_name               = null
  routing_http_request_x_amzn_mtls_clientcert_issuer_header_name        = null
  routing_http_request_x_amzn_mtls_clientcert_leaf_header_name          = null
  routing_http_request_x_amzn_mtls_clientcert_serial_number_header_name = null
  routing_http_request_x_amzn_mtls_clientcert_subject_header_name       = null
  routing_http_request_x_amzn_mtls_clientcert_validity_header_name      = null
  routing_http_request_x_amzn_tls_cipher_suite_header_name              = null
  routing_http_request_x_amzn_tls_version_header_name                   = null
  routing_http_response_access_control_allow_credentials_header_value   = null
  routing_http_response_access_control_allow_headers_header_value       = null
  routing_http_response_access_control_allow_methods_header_value       = null
  routing_http_response_access_control_allow_origin_header_value        = null
  routing_http_response_access_control_expose_headers_header_value      = null
  routing_http_response_access_control_max_age_header_value             = null
  routing_http_response_content_security_policy_header_value            = null
  routing_http_response_server_enabled                                  = true
  routing_http_response_strict_transport_security_header_value          = null
  routing_http_response_x_content_type_options_header_value             = null
  routing_http_response_x_frame_options_header_value                    = null
  ssl_policy                                                            = null
  tags                                                                  = {}
  tags_all                                                              = {}
  tcp_idle_timeout_seconds                                              = null
  default_action {
    target_group_arn = "arn:aws:elasticloadbalancing:eu-west-1:199329817097:targetgroup/paylogistics-alb-tg/e1df3addbb5e7971"
    type             = "forward"
    forward {
      target_group {
        arn    = "arn:aws:elasticloadbalancing:eu-west-1:199329817097:targetgroup/paylogistics-alb-tg/e1df3addbb5e7971"
        weight = 1
      }
    }
  }
}

# __generated__ by Terraform
resource "aws_lambda_function" "securecare_incident" {
  filename = "placeholder.zip"
  architectures                      = ["x86_64"]
  code_sha256                        = "ZJK20EH126Kn4RQ5bk/q7GJLGDV4BedVZssweQTzbpg="
  code_signing_config_arn            = null
  description                        = null
  function_name                      = "securecare-incident"
  handler                            = "handler.handler"
  kms_key_arn                        = null
  layers                             = []
  memory_size                        = 128
  package_type                       = "Zip"
  publish                            = null
  publish_to                         = null
  region                             = "eu-west-1"
  replace_security_groups_on_destroy = null
  replacement_security_group_ids     = null
  reserved_concurrent_executions     = -1
  role                               = "arn:aws:iam::199329817097:role/securecare-incident-lambda"
  runtime                            = "python3.12"
  skip_destroy                       = false
  source_code_hash                   = null
  source_kms_key_arn                 = null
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
  timeout                              = 10
  use_resource_timeout_for_propagation = null
  environment {
    variables = {
      ENV_NAME  = "securecare"
      TOPIC_ARN = "arn:aws:sns:eu-west-1:199329817097:securecare-alarms"
    }
  }
  ephemeral_storage {
    size = 512
  }
  logging_config {
    application_log_level = null
    log_format            = "Text"
    log_group             = "/aws/lambda/securecare-incident"
    system_log_level      = null
  }
  tracing_config {
    mode = "PassThrough"
  }
  lifecycle {
    ignore_changes = [filename, source_code_hash]
  }
}

# __generated__ by Terraform
resource "aws_lambda_function" "securecare_patients" {
  filename = "placeholder.zip"
  architectures                      = ["arm64"]
  code_sha256                        = "ZJK20EH126Kn4RQ5bk/q7GJLGDV4BedVZssweQTzbpg="
  code_signing_config_arn            = null
  description                        = "An Amazon Kinesis Analytics record pre-processor that receives Kinesis Producer Library (KPL) aggregates of JSON or CSV records as input and returns de-aggregated  records with a processing status."
  function_name                      = "securecare-patients"
  handler                            = "handlers.patients.handler"
  kms_key_arn                        = null
  layers                             = []
  memory_size                        = 256
  package_type                       = "Zip"
  publish                            = null
  publish_to                         = null
  region                             = "eu-west-1"
  replace_security_groups_on_destroy = null
  replacement_security_group_ids     = null
  reserved_concurrent_executions     = -1
  role                               = "arn:aws:iam::199329817097:role/securecare-patients-role"
  runtime                            = "python3.12"
  skip_destroy                       = false
  source_code_hash                   = null
  source_kms_key_arn                 = null
  tags = {
    "lambda-console:blueprint" = "kinesis-analytics-process-kpl-record"
  }
  tags_all = {
    "lambda-console:blueprint" = "kinesis-analytics-process-kpl-record"
  }
  timeout                              = 10
  use_resource_timeout_for_propagation = null
  environment {
    variables = {
      ALLOWED_ORIGIN = "https://outship.me"
      AUDIT_TABLE    = "securecare-audit"
      PATIENTS_TABLE = "securecare-patients"
    }
  }
  ephemeral_storage {
    size = 512
  }
  logging_config {
    application_log_level = null
    log_format            = "Text"
    log_group             = "/aws/lambda/securecare-patients"
    system_log_level      = null
  }
  tracing_config {
    mode = "PassThrough"
  }
  lifecycle {
    ignore_changes = [filename, source_code_hash]
  }
}

# __generated__ by Terraform
resource "aws_lambda_function" "securecare_appointments" {
  filename = "placeholder.zip"
  architectures                      = ["arm64"]
  code_sha256                        = "ZJK20EH126Kn4RQ5bk/q7GJLGDV4BedVZssweQTzbpg="
  code_signing_config_arn            = null
  description                        = "An Amazon Kinesis Analytics record pre-processor that receives Kinesis Producer Library (KPL) aggregates of JSON or CSV records as input and returns de-aggregated  records with a processing status."
  function_name                      = "securecare-appointments"
  handler                            = "handlers.appointments.handler"
  kms_key_arn                        = null
  layers                             = []
  memory_size                        = 256
  package_type                       = "Zip"
  publish                            = null
  publish_to                         = null
  region                             = "eu-west-1"
  replace_security_groups_on_destroy = null
  replacement_security_group_ids     = null
  reserved_concurrent_executions     = -1
  role                               = "arn:aws:iam::199329817097:role/securecare-appointments-role"
  runtime                            = "python3.12"
  skip_destroy                       = false
  source_code_hash                   = null
  source_kms_key_arn                 = null
  tags = {
    "lambda-console:blueprint" = "kinesis-analytics-process-kpl-record"
  }
  tags_all = {
    "lambda-console:blueprint" = "kinesis-analytics-process-kpl-record"
  }
  timeout                              = 15
  use_resource_timeout_for_propagation = null
  environment {
    variables = {
      ALLOWED_ORIGIN         = "https://outship.me"
      APPOINTMENTS_TABLE     = "securecare-appointments"
      ASSIGNMENTS_TABLE      = "securecare-assignments"
      AUDIT_TABLE            = "securecare-audit"
      CURSOR_HMAC_SECRET_ARN = "arn:aws:secretsmanager:eu-west-1:199329817097:secret:securecare/records/internal-token-gP6oU8"
      PATIENTS_TABLE         = "securecare-patients"
      USER_POOL_ID           = "eu-west-1_S51fCYW5c"
    }
  }
  ephemeral_storage {
    size = 512
  }
  logging_config {
    application_log_level = null
    log_format            = "Text"
    log_group             = "/aws/lambda/securecare-appointments"
    system_log_level      = null
  }
  tracing_config {
    mode = "PassThrough"
  }
  lifecycle {
    ignore_changes = [filename, source_code_hash]
  }
}

# __generated__ by Terraform
resource "aws_lb" "paylogistics_alb" {
  client_keep_alive                                            = 3600
  customer_owned_ipv4_pool                                     = null
  desync_mitigation_mode                                       = "defensive"
  dns_record_client_routing_policy                             = null
  drop_invalid_header_fields                                   = false
  enable_cross_zone_load_balancing                             = true
  enable_deletion_protection                                   = false
  enable_http2                                                 = true
  enable_prefix_for_ipv6_source_nat                            = "off"
  enable_tls_version_and_cipher_suite_headers                  = false
  enable_waf_fail_open                                         = false
  enable_xff_client_port                                       = false
  enable_zonal_shift                                           = false
  enforce_security_group_inbound_rules_on_private_link_traffic = null
  idle_timeout                                                 = 60
  internal                                                     = false
  ip_address_type                                              = "ipv4"
  load_balancer_type                                           = "application"
  name                                                         = "paylogistics-alb"
  name_prefix                                                  = null
  preserve_host_header                                         = false
  region                                                       = "eu-west-1"
  secondary_ips_auto_assigned_per_subnet                       = null
  security_groups                                              = ["sg-0efdffffd3a5147fa"]
  subnets                                                      = ["subnet-03c2cc38dc1a0f953", "subnet-075960f9041998fc5"]
  tags = {
    Name = "paylogistics-alb"
  }
  tags_all = {
    Name = "paylogistics-alb"
  }
  xff_header_processing_mode = "append"
  access_logs {
    bucket  = ""
    enabled = false
    prefix  = null
  }
  connection_logs {
    bucket  = ""
    enabled = false
    prefix  = null
  }
  health_check_logs {
    bucket  = ""
    enabled = false
    prefix  = null
  }
}

# __generated__ by Terraform
resource "aws_lambda_function" "securecare_cognito_sync" {
  filename = "placeholder.zip"
  architectures                      = ["arm64"]
  code_sha256                        = "ZJK20EH126Kn4RQ5bk/q7GJLGDV4BedVZssweQTzbpg="
  code_signing_config_arn            = null
  description                        = "An Amazon Kinesis Analytics record pre-processor that receives Kinesis Producer Library (KPL) aggregates of JSON or CSV records as input and returns de-aggregated  records with a processing status."
  function_name                      = "securecare-cognito-sync"
  handler                            = "handlers.cognito_sync.handler"
  kms_key_arn                        = null
  layers                             = []
  memory_size                        = 256
  package_type                       = "Zip"
  publish                            = null
  publish_to                         = null
  region                             = "eu-west-1"
  replace_security_groups_on_destroy = null
  replacement_security_group_ids     = null
  reserved_concurrent_executions     = -1
  role                               = "arn:aws:iam::199329817097:role/securecare-cognito-sync-role"
  runtime                            = "python3.12"
  skip_destroy                       = false
  source_code_hash                   = null
  source_kms_key_arn                 = null
  tags = {
    "lambda-console:blueprint" = "kinesis-analytics-process-kpl-record"
  }
  tags_all = {
    "lambda-console:blueprint" = "kinesis-analytics-process-kpl-record"
  }
  timeout                              = 10
  use_resource_timeout_for_propagation = null
  environment {
    variables = {
      PATIENTS_TABLE = "securecare-patients"
      USER_POOL_ID   = "eu-west-1_S51fCYW5c"
    }
  }
  ephemeral_storage {
    size = 512
  }
  logging_config {
    application_log_level = null
    log_format            = "Text"
    log_group             = "/aws/lambda/securecare-cognito-sync"
    system_log_level      = null
  }
  tracing_config {
    mode = "PassThrough"
  }
  lifecycle {
    ignore_changes = [filename, source_code_hash]
  }
}

# __generated__ by Terraform from "securecare/securecare-scanner"
resource "aws_ecs_service" "securecare_scanner" {
  availability_zone_rebalancing      = "ENABLED"
  cluster                            = "arn:aws:ecs:eu-west-1:199329817097:cluster/securecare"
  deployment_maximum_percent         = 200
  deployment_minimum_healthy_percent = 100
  desired_count                      = 1
  enable_ecs_managed_tags            = false
  enable_execute_command             = false
  force_delete                       = null
  force_new_deployment               = null
  health_check_grace_period_seconds  = 0
  iam_role                           = "/aws-service-role/ecs.amazonaws.com/AWSServiceRoleForECS"
  launch_type                        = "FARGATE"
  name                               = "securecare-scanner"
  platform_version                   = "LATEST"
  propagate_tags                     = "NONE"
  region                             = "eu-west-1"
  scheduling_strategy                = "REPLICA"
  sigint_rollback                    = null
  tags = {
    Phase   = "1"
    Project = "SecureCare"
  }
  tags_all = {
    Phase   = "1"
    Project = "SecureCare"
  }
  task_definition       = "securecare-scanner:2"
  triggers              = {}
  wait_for_steady_state = null
  deployment_circuit_breaker {
    enable   = true
    rollback = true
  }
  deployment_configuration {
    bake_time_in_minutes = "0"
    strategy             = "ROLLING"
  }
  deployment_controller {
    type = "ECS"
  }
  network_configuration {
    assign_public_ip = false
    security_groups  = ["sg-09dcfe041a81112a6"]
    subnets          = ["subnet-0830b31003781e347", "subnet-0f1700a0d1ee76817"]
  }
}

# __generated__ by Terraform
resource "aws_lambda_function" "securecare_assignments" {
  filename = "placeholder.zip"
  architectures                      = ["arm64"]
  code_sha256                        = "ZJK20EH126Kn4RQ5bk/q7GJLGDV4BedVZssweQTzbpg="
  code_signing_config_arn            = null
  description                        = "An Amazon Kinesis Analytics record pre-processor that receives Kinesis Producer Library (KPL) aggregates of JSON or CSV records as input and returns de-aggregated  records with a processing status."
  function_name                      = "securecare-assignments"
  handler                            = "handlers.assignments.handler"
  kms_key_arn                        = null
  layers                             = []
  memory_size                        = 256
  package_type                       = "Zip"
  publish                            = null
  publish_to                         = null
  region                             = "eu-west-1"
  replace_security_groups_on_destroy = null
  replacement_security_group_ids     = null
  reserved_concurrent_executions     = -1
  role                               = "arn:aws:iam::199329817097:role/securecare-assignments-role"
  runtime                            = "python3.12"
  skip_destroy                       = false
  source_code_hash                   = null
  source_kms_key_arn                 = null
  tags = {
    "lambda-console:blueprint" = "kinesis-analytics-process-kpl-record"
  }
  tags_all = {
    "lambda-console:blueprint" = "kinesis-analytics-process-kpl-record"
  }
  timeout                              = 10
  use_resource_timeout_for_propagation = null
  environment {
    variables = {
      ALLOWED_ORIGIN         = "https://outship.me"
      ASSIGNMENTS_TABLE      = "securecare-assignments"
      AUDIT_TABLE            = "securecare-audit"
      CURSOR_HMAC_SECRET_ARN = "arn:aws:secretsmanager:eu-west-1:199329817097:secret:securecare/records/internal-token-gP6oU8"
      PATIENTS_TABLE         = "securecare-patients"
      USER_POOL_ID           = "eu-west-1_S51fCYW5c"
    }
  }
  ephemeral_storage {
    size = 512
  }
  logging_config {
    application_log_level = null
    log_format            = "Text"
    log_group             = "/aws/lambda/securecare-assignments"
    system_log_level      = null
  }
  tracing_config {
    mode = "PassThrough"
  }
  lifecycle {
    ignore_changes = [filename, source_code_hash]
  }
}

# __generated__ by Terraform from "paylogistics-ecs-cluster/paylogistics-ecs-service"
resource "aws_ecs_service" "paylogistics_ecs_service" {
  availability_zone_rebalancing      = "ENABLED"
  cluster                            = "arn:aws:ecs:eu-west-1:199329817097:cluster/paylogistics-ecs-cluster"
  deployment_maximum_percent         = 200
  deployment_minimum_healthy_percent = 100
  desired_count                      = 1
  enable_ecs_managed_tags            = false
  enable_execute_command             = false
  force_delete                       = null
  force_new_deployment               = null
  health_check_grace_period_seconds  = 0
  iam_role                           = "/aws-service-role/ecs.amazonaws.com/AWSServiceRoleForECS"
  launch_type                        = "FARGATE"
  name                               = "paylogistics-ecs-service"
  platform_version                   = "LATEST"
  propagate_tags                     = "NONE"
  region                             = "eu-west-1"
  scheduling_strategy                = "REPLICA"
  sigint_rollback                    = null
  tags = {
    Name = "paylogistics-ecs-service"
  }
  tags_all = {
    Name = "paylogistics-ecs-service"
  }
  task_definition       = "paylogistics-ecs-task:2"
  triggers              = {}
  wait_for_steady_state = null
  deployment_circuit_breaker {
    enable   = false
    rollback = false
  }
  deployment_configuration {
    bake_time_in_minutes = "0"
    strategy             = "ROLLING"
  }
  deployment_controller {
    type = "ECS"
  }
  load_balancer {
    container_name   = "paylogistics-ecs-container"
    container_port   = 80
    elb_name         = null
    target_group_arn = "arn:aws:elasticloadbalancing:eu-west-1:199329817097:targetgroup/paylogistics-alb-tg/e1df3addbb5e7971"
  }
  network_configuration {
    assign_public_ip = true
    security_groups  = ["sg-0dfd1dc605ba9f413"]
    subnets          = ["subnet-03c2cc38dc1a0f953", "subnet-075960f9041998fc5"]
  }
}

# __generated__ by Terraform
resource "aws_lambda_function" "securecare_files" {
  filename = "placeholder.zip"
  architectures                      = ["arm64"]
  code_sha256                        = "ZJK20EH126Kn4RQ5bk/q7GJLGDV4BedVZssweQTzbpg="
  code_signing_config_arn            = null
  description                        = "An Amazon Kinesis Analytics record pre-processor that receives Kinesis Producer Library (KPL) aggregates of JSON or CSV records as input and returns de-aggregated  records with a processing status."
  function_name                      = "securecare-files"
  handler                            = "handlers.files.handler"
  kms_key_arn                        = null
  layers                             = []
  memory_size                        = 256
  package_type                       = "Zip"
  publish                            = null
  publish_to                         = null
  region                             = "eu-west-1"
  replace_security_groups_on_destroy = null
  replacement_security_group_ids     = null
  reserved_concurrent_executions     = -1
  role                               = "arn:aws:iam::199329817097:role/securecare-files-role"
  runtime                            = "python3.12"
  skip_destroy                       = false
  source_code_hash                   = null
  source_kms_key_arn                 = null
  tags = {
    "lambda-console:blueprint" = "kinesis-analytics-process-kpl-record"
  }
  tags_all = {
    "lambda-console:blueprint" = "kinesis-analytics-process-kpl-record"
  }
  timeout                              = 15
  use_resource_timeout_for_propagation = null
  environment {
    variables = {
      ALLOWED_ORIGIN         = "https://outship.me"
      ASSIGNMENTS_TABLE      = "securecare-assignments"
      AUDIT_TABLE            = "securecare-audit"
      CLEAN_BUCKET           = "securecare-clean-199329817097"
      CURSOR_HMAC_SECRET_ARN = "arn:aws:secretsmanager:eu-west-1:199329817097:secret:securecare/records/internal-token-gP6oU8"
      DOWNLOAD_URL_TTL       = "120"
      FILES_TABLE            = "securecare-files"
      KMS_KEY_ARN            = "arn:aws:kms:eu-west-1:199329817097:key/a5a38cac-f23c-4cbc-8524-8b5de906cb82"
      MAX_FILE_SIZE_BYTES    = "10485760"
      PATIENTS_TABLE         = "securecare-patients"
      QUARANTINE_BUCKET      = "securecare-quarantine-199329817097"
      UPLOADS_BUCKET         = "securecare-uploads-199329817097"
      UPLOAD_URL_TTL         = "300"
    }
  }
  ephemeral_storage {
    size = 512
  }
  logging_config {
    application_log_level = null
    log_format            = "Text"
    log_group             = "/aws/lambda/securecare-files"
    system_log_level      = null
  }
  tracing_config {
    mode = "PassThrough"
  }
  lifecycle {
    ignore_changes = [filename, source_code_hash]
  }
}

# __generated__ by Terraform
resource "aws_lambda_function" "securecare_visit_notes" {
  filename = "placeholder.zip"
  architectures                      = ["arm64"]
  code_sha256                        = "ZJK20EH126Kn4RQ5bk/q7GJLGDV4BedVZssweQTzbpg="
  code_signing_config_arn            = null
  description                        = "An Amazon Kinesis Analytics record pre-processor that receives Kinesis Producer Library (KPL) aggregates of JSON or CSV records as input and returns de-aggregated  records with a processing status."
  function_name                      = "securecare-visit-notes"
  handler                            = "handlers.visit_notes.handler"
  kms_key_arn                        = null
  layers                             = []
  memory_size                        = 256
  package_type                       = "Zip"
  publish                            = null
  publish_to                         = null
  region                             = "eu-west-1"
  replace_security_groups_on_destroy = null
  replacement_security_group_ids     = null
  reserved_concurrent_executions     = -1
  role                               = "arn:aws:iam::199329817097:role/securecare-visit-notes-role"
  runtime                            = "python3.12"
  skip_destroy                       = false
  source_code_hash                   = null
  source_kms_key_arn                 = null
  tags = {
    "lambda-console:blueprint" = "kinesis-analytics-process-kpl-record"
  }
  tags_all = {
    "lambda-console:blueprint" = "kinesis-analytics-process-kpl-record"
  }
  timeout                              = 15
  use_resource_timeout_for_propagation = null
  environment {
    variables = {
      ALLOWED_ORIGIN         = "https://outship.me"
      ASSIGNMENTS_TABLE      = "securecare-assignments"
      AUDIT_TABLE            = "securecare-audit"
      CURSOR_HMAC_SECRET_ARN = "arn:aws:secretsmanager:eu-west-1:199329817097:secret:securecare/records/internal-token-gP6oU8"
      PATIENTS_TABLE         = "securecare-patients"
      VISIT_NOTES_TABLE      = "securecare-visit-notes"
    }
  }
  ephemeral_storage {
    size = 512
  }
  logging_config {
    application_log_level = null
    log_format            = "Text"
    log_group             = "/aws/lambda/securecare-visit-notes"
    system_log_level      = null
  }
  tracing_config {
    mode = "PassThrough"
  }
  lifecycle {
    ignore_changes = [filename, source_code_hash]
  }
}
