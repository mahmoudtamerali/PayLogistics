# __generated__ by Terraform
# Please review these resources and move them into your main configuration files.

# __generated__ by Terraform from "securecare-visit-notes/apigw-h3e3y51de3"
resource "aws_lambda_permission" "securecare_visit_notes_apigw_h3e3y51de3" {
  action                   = "lambda:InvokeFunction"
  event_source_token       = null
  function_name            = "securecare-visit-notes"
  function_url_auth_type   = null
  invoked_via_function_url = null
  principal                = "apigateway.amazonaws.com"
  principal_org_id         = null
  qualifier                = null
  region                   = "eu-west-1"
  source_account           = null
  source_arn               = "arn:aws:execute-api:eu-west-1:199329817097:h3e3y51de3/*/*/*"
  statement_id             = "apigw-h3e3y51de3"
  statement_id_prefix      = null
}

# __generated__ by Terraform from "securecare-incident/AllowEventBridge"
resource "aws_lambda_permission" "securecare_incident_alloweventbridge" {
  action                   = "lambda:InvokeFunction"
  event_source_token       = null
  function_name            = "securecare-incident"
  function_url_auth_type   = null
  invoked_via_function_url = null
  principal                = "events.amazonaws.com"
  principal_org_id         = null
  qualifier                = null
  region                   = "eu-west-1"
  source_account           = null
  source_arn               = "arn:aws:events:eu-west-1:199329817097:rule/securecare-alarm-state-alarm"
  statement_id             = "AllowEventBridge"
  statement_id_prefix      = null
}

# __generated__ by Terraform from "eu-west-1_S51fCYW5c/doctor"
resource "aws_cognito_user_group" "doctor" {
  description  = "Doctors (assigned patients records and appointments)"
  name         = "doctor"
  precedence   = 2
  region       = "eu-west-1"
  role_arn     = null
  user_pool_id = "eu-west-1_S51fCYW5c"
}

# __generated__ by Terraform from "E3Q38QBU0IU3I6"
resource "aws_cloudfront_origin_access_control" "oac_paylogistics_web_project_2026_s3_eu_west_1_amazo_mvw754c4fni" {
  description                       = "Created by CloudFront"
  name                              = "oac-paylogistics-web-project-2026.s3.eu-west-1.amazo-mvw754c4fni"
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
}

# __generated__ by Terraform from "E6ZLZ174VMA19"
resource "aws_cloudfront_origin_access_control" "oac_paylogistics_web_project_2026_s3_eu_west_1_amazo_mvw684k4ee1" {
  description                       = "Created by CloudFront"
  name                              = "oac-paylogistics-web-project-2026.s3.eu-west-1.amazo-mvw684k4ee1"
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
}

# __generated__ by Terraform from "eu-west-1_S51fCYW5c/staff"
resource "aws_cognito_user_group" "staff" {
  description  = "Clinic staff (appointments and file uploads only)"
  name         = "staff"
  precedence   = 3
  region       = "eu-west-1"
  role_arn     = null
  user_pool_id = "eu-west-1_S51fCYW5c"
}

# __generated__ by Terraform from "eu-west-1_S51fCYW5c/265sf66rn74fpel2s798v26nd4"
resource "aws_cognito_user_pool_client" "securecare_web" {
  access_token_validity                         = 60
  allowed_oauth_flows                           = ["code"]
  allowed_oauth_flows_user_pool_client          = true
  allowed_oauth_scopes                          = ["email", "openid", "phone"]
  auth_session_validity                         = 3
  callback_urls                                 = ["http://localhost:8080/portal.html", "https://d84l1y8p4kdic.cloudfront.net", "https://outship.me/portal.html"]
  default_redirect_uri                          = null
  enable_propagate_additional_user_context_data = false
  enable_token_revocation                       = true
  explicit_auth_flows                           = ["ALLOW_REFRESH_TOKEN_AUTH", "ALLOW_USER_AUTH", "ALLOW_USER_SRP_AUTH"]
  generate_secret                               = null
  id_token_validity                             = 60
  logout_urls                                   = ["http://localhost:8080/index.html", "https://outship.me/index.html"]
  name                                          = "securecare-web"
  prevent_user_existence_errors                 = "ENABLED"
  read_attributes                               = []
  refresh_token_validity                        = 5
  region                                        = "eu-west-1"
  supported_identity_providers                  = ["COGNITO"]
  user_pool_id                                  = "eu-west-1_S51fCYW5c"
  write_attributes                              = []
  token_validity_units {
    access_token  = "minutes"
    id_token      = "minutes"
    refresh_token = "days"
  }
}

# __generated__ by Terraform from "securecare-patients/apigw-h3e3y51de3"
resource "aws_lambda_permission" "securecare_patients_apigw_h3e3y51de3" {
  action                   = "lambda:InvokeFunction"
  event_source_token       = null
  function_name            = "securecare-patients"
  function_url_auth_type   = null
  invoked_via_function_url = null
  principal                = "apigateway.amazonaws.com"
  principal_org_id         = null
  qualifier                = null
  region                   = "eu-west-1"
  source_account           = null
  source_arn               = "arn:aws:execute-api:eu-west-1:199329817097:h3e3y51de3/*/*/*"
  statement_id             = "apigw-h3e3y51de3"
  statement_id_prefix      = null
}

# __generated__ by Terraform from "securecare-export/apigw-h3e3y51de3"
resource "aws_lambda_permission" "securecare_export_apigw_h3e3y51de3" {
  action                   = "lambda:InvokeFunction"
  event_source_token       = null
  function_name            = "securecare-export"
  function_url_auth_type   = null
  invoked_via_function_url = null
  principal                = "apigateway.amazonaws.com"
  principal_org_id         = null
  qualifier                = null
  region                   = "eu-west-1"
  source_account           = null
  source_arn               = "arn:aws:execute-api:eu-west-1:199329817097:h3e3y51de3/*/*/*"
  statement_id             = "apigw-h3e3y51de3"
  statement_id_prefix      = null
}

# __generated__ by Terraform from "securecare-erase/apigw-h3e3y51de3"
resource "aws_lambda_permission" "securecare_erase_apigw_h3e3y51de3" {
  action                   = "lambda:InvokeFunction"
  event_source_token       = null
  function_name            = "securecare-erase"
  function_url_auth_type   = null
  invoked_via_function_url = null
  principal                = "apigateway.amazonaws.com"
  principal_org_id         = null
  qualifier                = null
  region                   = "eu-west-1"
  source_account           = null
  source_arn               = "arn:aws:execute-api:eu-west-1:199329817097:h3e3y51de3/*/*/*"
  statement_id             = "apigw-h3e3y51de3"
  statement_id_prefix      = null
}

# __generated__ by Terraform from "arn:aws:sns:eu-west-1:199329817097:securecare-alarms:ee651dbf-2c7f-490b-aa06-d0028557232c"
resource "aws_sns_topic_subscription" "email" {
  confirmation_timeout_in_minutes = null
  delivery_policy                 = null
  endpoint                        = "saifaboalnagaa@gmail.com"
  endpoint_auto_confirms          = null
  filter_policy                   = null
  filter_policy_scope             = null
  protocol                        = "email"
  raw_message_delivery            = false
  redrive_policy                  = null
  region                          = "eu-west-1"
  replay_policy                   = null
  subscription_role_arn           = null
  topic_arn                       = "arn:aws:sns:eu-west-1:199329817097:securecare-alarms"
}

# __generated__ by Terraform
resource "aws_kms_key" "this_kms_used_in_the_dynamodb_in_the_table_of_paymentvault" {
  bypass_policy_lockout_safety_check = null
  custom_key_store_id                = null
  customer_master_key_spec           = "SYMMETRIC_DEFAULT"
  deletion_window_in_days            = null
  description                        = "This KMS used in the DynamoDB in the table of PaymentVault"
  enable_key_rotation                = false
  is_enabled                         = true
  key_usage                          = "ENCRYPT_DECRYPT"
  multi_region                       = false
  policy = jsonencode({
    Id = "key-consolepolicy-3"
    Statement = [{
      Action = "kms:*"
      Effect = "Allow"
      Principal = {
        AWS = "arn:aws:iam::199329817097:root"
      }
      Resource = "*"
      Sid      = "Enable IAM User Permissions"
      }, {
      Action = ["kms:Create*", "kms:Describe*", "kms:Enable*", "kms:List*", "kms:Put*", "kms:Update*", "kms:Revoke*", "kms:Disable*", "kms:Get*", "kms:Delete*", "kms:TagResource", "kms:UntagResource", "kms:ScheduleKeyDeletion", "kms:CancelKeyDeletion", "kms:RotateKeyOnDemand"]
      Effect = "Allow"
      Principal = {
        AWS = ["arn:aws:iam::199329817097:role/aws-service-role/support.amazonaws.com/AWSServiceRoleForSupport", "arn:aws:iam::199329817097:user/Boda-123", "arn:aws:iam::199329817097:user/AMR-123", "arn:aws:iam::199329817097:user/mahmoud-123", "arn:aws:iam::199329817097:role/aws-service-role/ecs.amazonaws.com/AWSServiceRoleForECS", "arn:aws:iam::199329817097:role/aws-service-role/resource-explorer-2.amazonaws.com/AWSServiceRoleForResourceExplorer", "arn:aws:iam::199329817097:user/youssef-123", "arn:aws:iam::199329817097:user/saif-123", "arn:aws:iam::199329817097:role/aws-service-role/trustedadvisor.amazonaws.com/AWSServiceRoleForTrustedAdvisor", "arn:aws:iam::199329817097:role/aws-service-role/elasticloadbalancing.amazonaws.com/AWSServiceRoleForElasticLoadBalancing"]
      }
      Resource = "*"
      Sid      = "Allow access for Key Administrators"
      }, {
      Action = ["kms:Encrypt", "kms:Decrypt", "kms:ReEncrypt*", "kms:GenerateDataKey*", "kms:DescribeKey"]
      Effect = "Allow"
      Principal = {
        AWS = ["arn:aws:iam::199329817097:user/Boda-123", "arn:aws:iam::199329817097:user/AMR-123", "arn:aws:iam::199329817097:user/youssef-123", "arn:aws:iam::199329817097:user/mahmoud-123", "arn:aws:iam::199329817097:user/saif-123"]
      }
      Resource = "*"
      Sid      = "Allow use of the key"
      }, {
      Action = ["kms:CreateGrant", "kms:ListGrants", "kms:RevokeGrant"]
      Condition = {
        Bool = {
          "kms:GrantIsForAWSResource" = "true"
        }
      }
      Effect = "Allow"
      Principal = {
        AWS = ["arn:aws:iam::199329817097:user/Boda-123", "arn:aws:iam::199329817097:user/AMR-123", "arn:aws:iam::199329817097:user/youssef-123", "arn:aws:iam::199329817097:user/mahmoud-123", "arn:aws:iam::199329817097:user/saif-123"]
      }
      Resource = "*"
      Sid      = "Allow attachment of persistent resources"
    }]
    Version = "2012-10-17"
  })
  region                  = "eu-west-1"
  tags                    = {}
  tags_all                = {}
  xks_key_id              = null
}

# __generated__ by Terraform from "securecare-assignments/apigw-h3e3y51de3"
resource "aws_lambda_permission" "securecare_assignments_apigw_h3e3y51de3" {
  action                   = "lambda:InvokeFunction"
  event_source_token       = null
  function_name            = "securecare-assignments"
  function_url_auth_type   = null
  invoked_via_function_url = null
  principal                = "apigateway.amazonaws.com"
  principal_org_id         = null
  qualifier                = null
  region                   = "eu-west-1"
  source_account           = null
  source_arn               = "arn:aws:execute-api:eu-west-1:199329817097:h3e3y51de3/*/*/*"
  statement_id             = "apigw-h3e3y51de3"
  statement_id_prefix      = null
}

# __generated__ by Terraform from "eu-west-1_S51fCYW5c/patient"
resource "aws_cognito_user_group" "patient" {
  description  = "Patients (own data, export and erase)"
  name         = "patient"
  precedence   = 4
  region       = "eu-west-1"
  role_arn     = null
  user_pool_id = "eu-west-1_S51fCYW5c"
}

# __generated__ by Terraform from "securecare-files/AllowS3QuarantineBucketInvoke"
resource "aws_lambda_permission" "securecare_files_allows3quarantinebucketinvoke" {
  action                   = "lambda:InvokeFunction"
  event_source_token       = null
  function_name            = "securecare-files"
  function_url_auth_type   = null
  invoked_via_function_url = null
  principal                = "s3.amazonaws.com"
  principal_org_id         = null
  qualifier                = null
  region                   = "eu-west-1"
  source_account           = "199329817097"
  source_arn               = "arn:aws:s3:::securecare-quarantine-199329817097"
  statement_id             = "AllowS3QuarantineBucketInvoke"
  statement_id_prefix      = null
}

# __generated__ by Terraform from "alias/PaymentVaultKmsKey"
resource "aws_kms_alias" "alias_paymentvaultkmskey" {
  name          = "alias/PaymentVaultKmsKey"
  name_prefix   = null
  region        = "eu-west-1"
  target_key_id = "7d707d4a-9d99-479f-a99f-3658931a6178"
}

# __generated__ by Terraform from "securecare-appointments/apigw-h3e3y51de3"
resource "aws_lambda_permission" "securecare_appointments_apigw_h3e3y51de3" {
  action                   = "lambda:InvokeFunction"
  event_source_token       = null
  function_name            = "securecare-appointments"
  function_url_auth_type   = null
  invoked_via_function_url = null
  principal                = "apigateway.amazonaws.com"
  principal_org_id         = null
  qualifier                = null
  region                   = "eu-west-1"
  source_account           = null
  source_arn               = "arn:aws:execute-api:eu-west-1:199329817097:h3e3y51de3/*/*/*"
  statement_id             = "apigw-h3e3y51de3"
  statement_id_prefix      = null
}

# __generated__ by Terraform from "eu-west-1_S51fCYW5c/admin"
resource "aws_cognito_user_group" "admin" {
  description  = "System administrators (audit access)"
  name         = "admin"
  precedence   = 1
  region       = "eu-west-1"
  role_arn     = null
  user_pool_id = "eu-west-1_S51fCYW5c"
}

# __generated__ by Terraform from "securecare-files/apigw-h3e3y51de3"
resource "aws_lambda_permission" "securecare_files_apigw_h3e3y51de3" {
  action                   = "lambda:InvokeFunction"
  event_source_token       = null
  function_name            = "securecare-files"
  function_url_auth_type   = null
  invoked_via_function_url = null
  principal                = "apigateway.amazonaws.com"
  principal_org_id         = null
  qualifier                = null
  region                   = "eu-west-1"
  source_account           = null
  source_arn               = "arn:aws:execute-api:eu-west-1:199329817097:h3e3y51de3/*/*/*"
  statement_id             = "apigw-h3e3y51de3"
  statement_id_prefix      = null
}

# __generated__ by Terraform from "securecare-alarm-state-alarm/terraform-CLzseE5dbC4FkY8ZI0V0X5tczs"
resource "aws_cloudwatch_event_target" "securecare_alarm_state_alarm_terraform_clzsee5dbc4fky8zi0v0x5tczs" {
  arn            = "arn:aws:lambda:eu-west-1:199329817097:function:securecare-incident"
  event_bus_name = "default"
  force_destroy  = false
  input          = null
  input_path     = null
  region         = "eu-west-1"
  role_arn       = null
  rule           = "securecare-alarm-state-alarm"
  target_id      = "terraform-CLzseE5dbC4FkY8ZI0V0X5tczs"
  retry_policy {
    maximum_event_age_in_seconds = 3600
    maximum_retry_attempts       = 2
  }
}

# __generated__ by Terraform from "alias/securecare-data"
resource "aws_kms_alias" "alias_securecare_data" {
  name          = "alias/securecare-data"
  name_prefix   = null
  region        = "eu-west-1"
  target_key_id = "a5a38cac-f23c-4cbc-8524-8b5de906cb82"
}

# __generated__ by Terraform from "securecare-files/AllowS3CleanBucketInvoke"
resource "aws_lambda_permission" "securecare_files_allows3cleanbucketinvoke" {
  action                   = "lambda:InvokeFunction"
  event_source_token       = null
  function_name            = "securecare-files"
  function_url_auth_type   = null
  invoked_via_function_url = null
  principal                = "s3.amazonaws.com"
  principal_org_id         = null
  qualifier                = null
  region                   = "eu-west-1"
  source_account           = "199329817097"
  source_arn               = "arn:aws:s3:::securecare-clean-199329817097"
  statement_id             = "AllowS3CleanBucketInvoke"
  statement_id_prefix      = null
}

# __generated__ by Terraform from "securecare-cognito-sync/CSI_PostConfirmation_eu-west-1S51fCYW5c_CSI_PostConfirmation"
resource "aws_lambda_permission" "securecare_cognito_sync_csi_postconfirmation_eu_west_1s51fcyw5c_csi_postconfirmation" {
  action                   = "lambda:InvokeFunction"
  event_source_token       = null
  function_name            = "securecare-cognito-sync"
  function_url_auth_type   = null
  invoked_via_function_url = null
  principal                = "cognito-idp.amazonaws.com"
  principal_org_id         = null
  qualifier                = null
  region                   = "eu-west-1"
  source_account           = null
  source_arn               = "arn:aws:cognito-idp:eu-west-1:199329817097:userpool/eu-west-1_S51fCYW5c"
  statement_id             = "CSI_PostConfirmation_eu-west-1S51fCYW5c_CSI_PostConfirmation"
  statement_id_prefix      = null
}

# __generated__ by Terraform from "eu-west-1_S51fCYW5c"
resource "aws_cognito_user_pool" "user_pool_kzorqo" {
  alias_attributes           = null
  auto_verified_attributes   = ["email"]
  deletion_protection        = "ACTIVE"
  email_verification_message = null
  email_verification_subject = null
  mfa_configuration          = "OPTIONAL"
  name                       = "User pool - kzorqo"
  region                     = "eu-west-1"
  sms_authentication_message = null
  sms_verification_message   = null
  tags                       = {}
  tags_all                   = {}
  user_pool_tier             = "ESSENTIALS"
  username_attributes        = ["email"]
  account_recovery_setting {
    recovery_mechanism {
      name     = "verified_email"
      priority = 1
    }
    recovery_mechanism {
      name     = "verified_phone_number"
      priority = 2
    }
  }
  admin_create_user_config {
    allow_admin_create_user_only = false
  }
  email_configuration {
    configuration_set      = null
    email_sending_account  = "COGNITO_DEFAULT"
    from_email_address     = null
    reply_to_email_address = null
    source_arn             = null
  }
  lambda_config {
    create_auth_challenge          = null
    custom_message                 = null
    define_auth_challenge          = null
    kms_key_id                     = null
    post_authentication            = null
    post_confirmation              = "arn:aws:lambda:eu-west-1:199329817097:function:securecare-cognito-sync"
    pre_authentication             = null
    pre_sign_up                    = null
    pre_token_generation           = null
    user_migration                 = null
    verify_auth_challenge_response = null
  }
  password_policy {
    minimum_length                   = 12
    password_history_size            = 0
    require_lowercase                = true
    require_numbers                  = true
    require_symbols                  = true
    require_uppercase                = true
    temporary_password_validity_days = 7
  }
  schema {
    attribute_data_type      = "String"
    developer_only_attribute = false
    mutable                  = true
    name                     = "email"
    required                 = true
    string_attribute_constraints {
      max_length = "2048"
      min_length = "0"
    }
  }
  schema {
    attribute_data_type      = "String"
    developer_only_attribute = false
    mutable                  = true
    name                     = "name"
    required                 = true
    string_attribute_constraints {
      max_length = "2048"
      min_length = "0"
    }
  }
  schema {
    attribute_data_type      = "String"
    developer_only_attribute = false
    mutable                  = true
    name                     = "phone_number"
    required                 = true
    string_attribute_constraints {
      max_length = "2048"
      min_length = "0"
    }
  }
  sign_in_policy {
    allowed_first_auth_factors = ["PASSWORD"]
  }
  software_token_mfa_configuration {
    enabled = true
  }
  username_configuration {
    case_sensitive = false
  }
  verification_message_template {
    default_email_option  = "CONFIRM_WITH_CODE"
    email_message         = null
    email_message_by_link = null
    email_subject         = null
    email_subject_by_link = null
    sms_message           = null
  }
  web_authn_configuration {
    relying_party_id  = null
    user_verification = null
  }
}

# __generated__ by Terraform from "securecare-audit/apigw-h3e3y51de3"
resource "aws_lambda_permission" "securecare_audit_apigw_h3e3y51de3" {
  action                   = "lambda:InvokeFunction"
  event_source_token       = null
  function_name            = "securecare-audit"
  function_url_auth_type   = null
  invoked_via_function_url = null
  principal                = "apigateway.amazonaws.com"
  principal_org_id         = null
  qualifier                = null
  region                   = "eu-west-1"
  source_account           = null
  source_arn               = "arn:aws:execute-api:eu-west-1:199329817097:h3e3y51de3/*/*/*"
  statement_id             = "apigw-h3e3y51de3"
  statement_id_prefix      = null
}

# __generated__ by Terraform
resource "aws_kms_key" "securecare_data_is_a_kms_used_for_encrypt_logs_files_and_database" {
  bypass_policy_lockout_safety_check = null
  custom_key_store_id                = null
  customer_master_key_spec           = "SYMMETRIC_DEFAULT"
  deletion_window_in_days            = null
  description                        = "securecare-data is a KMS used for encrypt logs, files and database"
  enable_key_rotation                = false
  is_enabled                         = true
  key_usage                          = "ENCRYPT_DECRYPT"
  multi_region                       = false
  policy = jsonencode({
    Id = "key-consolepolicy-3"
    Statement = [{
      Action = "kms:*"
      Effect = "Allow"
      Principal = {
        AWS = "arn:aws:iam::199329817097:root"
      }
      Resource = "*"
      Sid      = "Enable IAM User Permissions"
      }, {
      Action = ["kms:Create*", "kms:Describe*", "kms:Enable*", "kms:List*", "kms:Put*", "kms:Update*", "kms:Revoke*", "kms:Disable*", "kms:Get*", "kms:Delete*", "kms:TagResource", "kms:UntagResource", "kms:ScheduleKeyDeletion", "kms:CancelKeyDeletion", "kms:RotateKeyOnDemand"]
      Effect = "Allow"
      Principal = {
        AWS = ["arn:aws:iam::199329817097:user/AMR-123", "arn:aws:iam::199329817097:user/saif-123", "arn:aws:iam::199329817097:role/aws-service-role/ecs.amazonaws.com/AWSServiceRoleForECS", "arn:aws:iam::199329817097:user/Boda-123", "arn:aws:iam::199329817097:user/youssef-123", "arn:aws:iam::199329817097:user/mahmoud-123", "arn:aws:iam::199329817097:role/aws-service-role/ops.apigateway.amazonaws.com/AWSServiceRoleForAPIGateway", "arn:aws:iam::199329817097:role/aws-service-role/resource-explorer-2.amazonaws.com/AWSServiceRoleForResourceExplorer", "arn:aws:iam::199329817097:role/aws-service-role/elasticloadbalancing.amazonaws.com/AWSServiceRoleForElasticLoadBalancing", "arn:aws:iam::199329817097:role/aws-service-role/support.amazonaws.com/AWSServiceRoleForSupport"]
      }
      Resource = "*"
      Sid      = "Allow access for Key Administrators"
      }, {
      Action = ["kms:Encrypt", "kms:Decrypt", "kms:ReEncrypt*", "kms:GenerateDataKey*", "kms:DescribeKey"]
      Effect = "Allow"
      Principal = {
        AWS = ["arn:aws:iam::199329817097:user/AMR-123", "arn:aws:iam::199329817097:user/saif-123", "arn:aws:iam::199329817097:role/aws-service-role/ecs.amazonaws.com/AWSServiceRoleForECS", "arn:aws:iam::199329817097:user/Boda-123", "arn:aws:iam::199329817097:user/youssef-123", "arn:aws:iam::199329817097:user/mahmoud-123", "arn:aws:iam::199329817097:role/aws-service-role/ops.apigateway.amazonaws.com/AWSServiceRoleForAPIGateway", "arn:aws:iam::199329817097:role/aws-service-role/resource-explorer-2.amazonaws.com/AWSServiceRoleForResourceExplorer", "arn:aws:iam::199329817097:role/aws-service-role/elasticloadbalancing.amazonaws.com/AWSServiceRoleForElasticLoadBalancing", "arn:aws:iam::199329817097:role/aws-service-role/support.amazonaws.com/AWSServiceRoleForSupport"]
      }
      Resource = "*"
      Sid      = "Allow use of the key"
      }, {
      Action = ["kms:CreateGrant", "kms:ListGrants", "kms:RevokeGrant"]
      Condition = {
        Bool = {
          "kms:GrantIsForAWSResource" = "true"
        }
      }
      Effect = "Allow"
      Principal = {
        AWS = ["arn:aws:iam::199329817097:user/AMR-123", "arn:aws:iam::199329817097:user/saif-123", "arn:aws:iam::199329817097:role/aws-service-role/ecs.amazonaws.com/AWSServiceRoleForECS", "arn:aws:iam::199329817097:user/Boda-123", "arn:aws:iam::199329817097:user/youssef-123", "arn:aws:iam::199329817097:user/mahmoud-123", "arn:aws:iam::199329817097:role/aws-service-role/ops.apigateway.amazonaws.com/AWSServiceRoleForAPIGateway", "arn:aws:iam::199329817097:role/aws-service-role/resource-explorer-2.amazonaws.com/AWSServiceRoleForResourceExplorer", "arn:aws:iam::199329817097:role/aws-service-role/elasticloadbalancing.amazonaws.com/AWSServiceRoleForElasticLoadBalancing", "arn:aws:iam::199329817097:role/aws-service-role/support.amazonaws.com/AWSServiceRoleForSupport"]
      }
      Resource = "*"
      Sid      = "Allow attachment of persistent resources"
    }]
    Version = "2012-10-17"
  })
  region                  = "eu-west-1"
  tags                    = {}
  tags_all                = {}
  xks_key_id              = null
}

# __generated__ by Terraform from "eu-west-1s51fcyw5c"
resource "aws_cognito_user_pool_domain" "eu_west_1s51fcyw5c" {
  certificate_arn       = null
  domain                = "eu-west-1s51fcyw5c"
  managed_login_version = 2
  region                = "eu-west-1"
  user_pool_id          = "eu-west-1_S51fCYW5c"
}

# __generated__ by Terraform from "arn:aws:acm:us-east-1:199329817097:certificate/96d4616a-be7c-4d8c-a485-c298fd790df5"
resource "aws_acm_certificate" "outship_me" {
  provider                  = aws.us_east_1
  certificate_authority_arn = null
  certificate_body          = null
  certificate_chain         = null
  domain_name               = "outship.me"
  early_renewal_duration    = null
  key_algorithm             = "RSA_2048"
  private_key               = null # sensitive
  private_key_wo            = null
  private_key_wo_version    = null
  region                    = "us-east-1"
  subject_alternative_names = ["*.outship.me", "outship.me"]
  tags                      = {}
  tags_all                  = {}
  validation_method         = "DNS"
  options {
    certificate_transparency_logging_preference = "ENABLED"
    export                                      = "DISABLED"
  }
}

# __generated__ by Terraform from "601632d7-0f21-4a55-ade0-1a536084b11f/SecureCare-WAF/CLOUDFRONT"
resource "aws_wafv2_web_acl" "securecare_waf" {
  provider      = aws.us_east_1
  description   = null
  name          = "SecureCare-WAF"
  name_prefix   = null
  region        = "us-east-1"
  rule_json     = null
  scope         = "CLOUDFRONT"
  tags          = {}
  tags_all      = {}
  token_domains = []
  default_action {
    allow {
    }
  }
  rule {
    name     = "Rate_Limiting_Rule"
    priority = 4
    action {
      block {
      }
    }
    statement {
      rate_based_statement {
        aggregate_key_type    = "IP"
        evaluation_window_sec = 300
        limit                 = 500
      }
    }
    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "Rate_Limiting_Rule"
      sampled_requests_enabled   = true
    }
  }
  rule {
    name     = "AWS-AWSManagedRulesAPISecurityRuleSet"
    priority = 3
    override_action {
      none {
      }
    }
    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesAPISecurityRuleSet"
        vendor_name = "AWS"
        version     = null
      }
    }
    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "AWS-AWSManagedRulesAPISecurityRuleSet"
      sampled_requests_enabled   = true
    }
  }
  rule {
    name     = "AWS-AWSManagedRulesCommonRuleSet"
    priority = 0
    override_action {
      none {
      }
    }
    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesCommonRuleSet"
        vendor_name = "AWS"
        version     = null
      }
    }
    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "AWS-AWSManagedRulesCommonRuleSet"
      sampled_requests_enabled   = true
    }
  }
  rule {
    name     = "AWS-AWSManagedRulesSQLiRuleSet"
    priority = 2
    override_action {
      none {
      }
    }
    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesSQLiRuleSet"
        vendor_name = "AWS"
        version     = null
      }
    }
    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "AWS-AWSManagedRulesSQLiRuleSet"
      sampled_requests_enabled   = true
    }
  }
  visibility_config {
    cloudwatch_metrics_enabled = true
    metric_name                = "SecureCare-WAF"
    sampled_requests_enabled   = true
  }
}
