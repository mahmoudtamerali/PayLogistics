import {
  to = aws_lambda_permission.securecare_appointments_apigw_h3e3y51de3
  id = "securecare-appointments/apigw-h3e3y51de3"
}

import {
  to = aws_lambda_permission.securecare_assignments_apigw_h3e3y51de3
  id = "securecare-assignments/apigw-h3e3y51de3"
}

import {
  to = aws_lambda_permission.securecare_audit_apigw_h3e3y51de3
  id = "securecare-audit/apigw-h3e3y51de3"
}

import {
  to = aws_lambda_permission.securecare_cognito_sync_csi_postconfirmation_eu_west_1s51fcyw5c_csi_postconfirmation
  id = "securecare-cognito-sync/CSI_PostConfirmation_eu-west-1S51fCYW5c_CSI_PostConfirmation"
}

import {
  to = aws_lambda_permission.securecare_erase_apigw_h3e3y51de3
  id = "securecare-erase/apigw-h3e3y51de3"
}

import {
  to = aws_lambda_permission.securecare_export_apigw_h3e3y51de3
  id = "securecare-export/apigw-h3e3y51de3"
}

import {
  to = aws_lambda_permission.securecare_files_apigw_h3e3y51de3
  id = "securecare-files/apigw-h3e3y51de3"
}

import {
  to = aws_lambda_permission.securecare_files_allows3cleanbucketinvoke
  id = "securecare-files/AllowS3CleanBucketInvoke"
}

import {
  to = aws_lambda_permission.securecare_files_allows3quarantinebucketinvoke
  id = "securecare-files/AllowS3QuarantineBucketInvoke"
}

import {
  to = aws_lambda_permission.securecare_incident_alloweventbridge
  id = "securecare-incident/AllowEventBridge"
}

import {
  to = aws_lambda_permission.securecare_patients_apigw_h3e3y51de3
  id = "securecare-patients/apigw-h3e3y51de3"
}

import {
  to = aws_lambda_permission.securecare_visit_notes_apigw_h3e3y51de3
  id = "securecare-visit-notes/apigw-h3e3y51de3"
}

import {
  to = aws_cloudwatch_event_target.securecare_alarm_state_alarm_terraform_clzsee5dbc4fky8zi0v0x5tczs
  id = "securecare-alarm-state-alarm/terraform-CLzseE5dbC4FkY8ZI0V0X5tczs"
}

import {
  to = aws_sns_topic_subscription.email
  id = "arn:aws:sns:eu-west-1:199329817097:securecare-alarms:ee651dbf-2c7f-490b-aa06-d0028557232c"
}

import {
  to = aws_cognito_user_pool.user_pool_kzorqo
  id = "eu-west-1_S51fCYW5c"
}

import {
  to = aws_cognito_user_pool_client.securecare_web
  id = "eu-west-1_S51fCYW5c/265sf66rn74fpel2s798v26nd4"
}

import {
  to = aws_cognito_user_group.doctor
  id = "eu-west-1_S51fCYW5c/doctor"
}

import {
  to = aws_cognito_user_group.staff
  id = "eu-west-1_S51fCYW5c/staff"
}

import {
  to = aws_cognito_user_group.patient
  id = "eu-west-1_S51fCYW5c/patient"
}

import {
  to = aws_cognito_user_group.admin
  id = "eu-west-1_S51fCYW5c/admin"
}

import {
  to = aws_cognito_user_pool_domain.eu_west_1s51fcyw5c
  id = "eu-west-1s51fcyw5c"
}

import {
  to = aws_kms_key.this_kms_used_in_the_dynamodb_in_the_table_of_paymentvault
  id = "7d707d4a-9d99-479f-a99f-3658931a6178"
}

import {
  to = aws_kms_alias.alias_paymentvaultkmskey
  id = "alias/PaymentVaultKmsKey"
}

import {
  to = aws_kms_key.securecare_data_is_a_kms_used_for_encrypt_logs_files_and_database
  id = "a5a38cac-f23c-4cbc-8524-8b5de906cb82"
}

import {
  to = aws_kms_alias.alias_securecare_data
  id = "alias/securecare-data"
}

import {
  to = aws_cloudfront_origin_access_control.oac_paylogistics_web_project_2026_s3_eu_west_1_amazo_mvw684k4ee1
  id = "E6ZLZ174VMA19"
}

import {
  to = aws_cloudfront_origin_access_control.oac_paylogistics_web_project_2026_s3_eu_west_1_amazo_mvw754c4fni
  id = "E3Q38QBU0IU3I6"
}

import {
  provider = aws.us_east_1
  to = aws_wafv2_web_acl.securecare_waf
  id = "601632d7-0f21-4a55-ade0-1a536084b11f/SecureCare-WAF/CLOUDFRONT"
}

import {
  provider = aws.us_east_1
  to = aws_acm_certificate.outship_me
  id = "arn:aws:acm:us-east-1:199329817097:certificate/96d4616a-be7c-4d8c-a485-c298fd790df5"
}
