import {
  to = aws_iam_role_policy.lambdadynamodbpaymentvaultrole_lambdadynamodbpaymentvaultrolepolicy
  id = "LambdaDynamoDBPaymentVaultRole:LambdaDynamoDBPaymentVaultRolePolicy"
}

import {
  to = aws_iam_role_policy_attachment.securecare_backend_infra_role_amazonec2containerregistrypoweruser
  id = "SecureCare-Backend-Infra-Role/arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPowerUser"
}

import {
  to = aws_iam_role_policy.securecare_frontend_deploy_policy_securecare_frontend_s3_deploy
  id = "SecureCare-Frontend-Deploy-Policy:SecureCare-Frontend-S3-Deploy"
}

import {
  to = aws_iam_role_policy.securecare_lambda_deploy_and_update_role_securecare_lambda_deploy_update_policy
  id = "SecureCare-Lambda-Deploy-And-Update-Role:SecureCare-Lambda-Deploy-Update-Policy"
}

import {
  to = aws_iam_role_policy_attachment.paylogistics_ecs_execution_role_amazonecstaskexecutionrolepolicy
  id = "paylogistics-ecs-execution-role/arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
}

import {
  to = aws_iam_role_policy.securecare_appointments_role_securecare_appointments_rolepolicy
  id = "securecare-appointments-role:securecare-appointments-rolePolicy"
}

import {
  to = aws_iam_role_policy.securecare_appointments_role_securecare_cursor_secret_access
  id = "securecare-appointments-role:securecare-cursor-secret-access"
}

import {
  to = aws_iam_role_policy.securecare_appointments_role_securecare_kms_access
  id = "securecare-appointments-role:securecare-kms-access"
}

import {
  to = aws_iam_role_policy.securecare_assignments_role_securecare_assignments_rolepolicy
  id = "securecare-assignments-role:securecare-assignments-rolePolicy"
}

import {
  to = aws_iam_role_policy.securecare_assignments_role_securecare_cursor_secret_access
  id = "securecare-assignments-role:securecare-cursor-secret-access"
}

import {
  to = aws_iam_role_policy.securecare_assignments_role_securecare_kms_access
  id = "securecare-assignments-role:securecare-kms-access"
}

import {
  to = aws_iam_role_policy.securecare_audit_role_securecare_audit_rolepolicy
  id = "securecare-audit-role:securecare-audit-rolePolicy"
}

import {
  to = aws_iam_role_policy.securecare_audit_role_securecare_cursor_secret_access
  id = "securecare-audit-role:securecare-cursor-secret-access"
}

import {
  to = aws_iam_role_policy.securecare_audit_role_securecare_kms_access
  id = "securecare-audit-role:securecare-kms-access"
}

import {
  to = aws_iam_role_policy.securecare_cognito_sync_role_securecare_cognito_sync_rolepolicy
  id = "securecare-cognito-sync-role:securecare-cognito-sync-rolePolicy"
}

import {
  to = aws_iam_role_policy.securecare_cognito_sync_role_securecare_kms_access
  id = "securecare-cognito-sync-role:securecare-kms-access"
}

import {
  to = aws_iam_role_policy.securecare_erase_role_securecare_erase_rolepolicy
  id = "securecare-erase-role:securecare-erase-rolePolicy"
}

import {
  to = aws_iam_role_policy.securecare_erase_role_securecare_kms_access
  id = "securecare-erase-role:securecare-kms-access"
}

import {
  to = aws_iam_role_policy.securecare_export_role_securecare_export_rolepolicy
  id = "securecare-export-role:securecare-export-rolePolicy"
}

import {
  to = aws_iam_role_policy.securecare_export_role_securecare_kms_access
  id = "securecare-export-role:securecare-kms-access"
}

import {
  to = aws_iam_role_policy.securecare_files_role_securecare_cursor_secret_access
  id = "securecare-files-role:securecare-cursor-secret-access"
}

import {
  to = aws_iam_role_policy.securecare_files_role_securecare_files_rolepolicy
  id = "securecare-files-role:securecare-files-rolePolicy"
}

import {
  to = aws_iam_role_policy.securecare_files_role_securecare_hydration_access
  id = "securecare-files-role:securecare-hydration-access"
}

import {
  to = aws_iam_role_policy.securecare_incident_lambda_incident
  id = "securecare-incident-lambda:incident"
}

import {
  to = aws_iam_role_policy.securecare_patients_role_securecare_kms_access
  id = "securecare-patients-role:securecare-kms-access"
}

import {
  to = aws_iam_role_policy.securecare_patients_role_securecare_least_privilege
  id = "securecare-patients-role:securecare-least-privilege"
}

import {
  to = aws_iam_role_policy_attachment.securecare_patients_role_mvphlsm5_awslambdabasicexecutionrole_07a23b5b_6fa5_4a35_bad6_e33c212e1e9a
  id = "securecare-patients-role-mvphlsm5/arn:aws:iam::199329817097:policy/service-role/AWSLambdaBasicExecutionRole-07a23b5b-6fa5-4a35-bad6-e33c212e1e9a"
}

import {
  to = aws_iam_role_policy.securecare_records_execution_read_internal_token
  id = "securecare-records-execution:read-internal-token"
}

import {
  to = aws_iam_role_policy_attachment.securecare_records_execution_amazonecstaskexecutionrolepolicy
  id = "securecare-records-execution/arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
}

import {
  to = aws_iam_role_policy.securecare_records_task_records_data_access
  id = "securecare-records-task:records-data-access"
}

import {
  to = aws_iam_role_policy_attachment.securecare_scanner_execution_amazonecstaskexecutionrolepolicy
  id = "securecare-scanner-execution/arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
}

import {
  to = aws_iam_role_policy.securecare_scanner_task_scanner_data_access
  id = "securecare-scanner-task:scanner-data-access"
}

import {
  to = aws_iam_role_policy.securecare_visit_notes_role_securecare_cursor_secret_access
  id = "securecare-visit-notes-role:securecare-cursor-secret-access"
}

import {
  to = aws_iam_role_policy.securecare_visit_notes_role_securecare_hydration_access
  id = "securecare-visit-notes-role:securecare-hydration-access"
}

import {
  to = aws_iam_role_policy.securecare_visit_notes_role_securecare_kms_access
  id = "securecare-visit-notes-role:securecare-kms-access"
}

import {
  to = aws_iam_role_policy.securecare_visit_notes_role_securecare_visit_notes_rolepolicy
  id = "securecare-visit-notes-role:securecare-visit-notes-rolePolicy"
}

import {
  to = aws_iam_user_policy_attachment.amr_123_administratoraccess
  id = "AMR-123/arn:aws:iam::aws:policy/AdministratorAccess"
}

import {
  to = aws_iam_user_policy_attachment.amr_123_iamuserchangepassword
  id = "AMR-123/arn:aws:iam::aws:policy/IAMUserChangePassword"
}

import {
  to = aws_iam_user_policy_attachment.amr_123_awsbillingreadonlyaccess
  id = "AMR-123/arn:aws:iam::aws:policy/AWSBillingReadOnlyAccess"
}

import {
  to = aws_iam_user_policy_attachment.boda_123_administratoraccess
  id = "Boda-123/arn:aws:iam::aws:policy/AdministratorAccess"
}

import {
  to = aws_iam_user_policy_attachment.boda_123_iamuserchangepassword
  id = "Boda-123/arn:aws:iam::aws:policy/IAMUserChangePassword"
}

import {
  to = aws_iam_user_policy_attachment.boda_123_awsbillingreadonlyaccess
  id = "Boda-123/arn:aws:iam::aws:policy/AWSBillingReadOnlyAccess"
}

import {
  to = aws_iam_user_policy_attachment.mahmoud_123_administratoraccess
  id = "mahmoud-123/arn:aws:iam::aws:policy/AdministratorAccess"
}

import {
  to = aws_iam_user_policy_attachment.mahmoud_123_iamuserchangepassword
  id = "mahmoud-123/arn:aws:iam::aws:policy/IAMUserChangePassword"
}

import {
  to = aws_iam_user_policy_attachment.mahmoud_123_awsbillingreadonlyaccess
  id = "mahmoud-123/arn:aws:iam::aws:policy/AWSBillingReadOnlyAccess"
}

import {
  to = aws_iam_user_policy_attachment.saif_123_administratoraccess
  id = "saif-123/arn:aws:iam::aws:policy/AdministratorAccess"
}

import {
  to = aws_iam_user_policy_attachment.saif_123_iamuserchangepassword
  id = "saif-123/arn:aws:iam::aws:policy/IAMUserChangePassword"
}

import {
  to = aws_iam_user_policy_attachment.saif_123_awsbillingreadonlyaccess
  id = "saif-123/arn:aws:iam::aws:policy/AWSBillingReadOnlyAccess"
}

import {
  to = aws_iam_user_policy_attachment.youssef_123_administratoraccess
  id = "youssef-123/arn:aws:iam::aws:policy/AdministratorAccess"
}

import {
  to = aws_iam_user_policy_attachment.youssef_123_iamuserchangepassword
  id = "youssef-123/arn:aws:iam::aws:policy/IAMUserChangePassword"
}

import {
  to = aws_iam_user_policy_attachment.youssef_123_awsbillingreadonlyaccess
  id = "youssef-123/arn:aws:iam::aws:policy/AWSBillingReadOnlyAccess"
}

import {
  to = aws_iam_openid_connect_provider.token_actions_githubusercontent_com
  id = "arn:aws:iam::199329817097:oidc-provider/token.actions.githubusercontent.com"
}
