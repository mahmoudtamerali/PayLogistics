# __generated__ by Terraform
# Please review these resources and move them into your main configuration files.

# __generated__ by Terraform from "mahmoud-123/arn:aws:iam::aws:policy/AdministratorAccess"
resource "aws_iam_user_policy_attachment" "mahmoud_123_administratoraccess" {
  policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
  user       = "mahmoud-123"
}

# __generated__ by Terraform from "securecare-incident-lambda:incident"
resource "aws_iam_role_policy" "securecare_incident_lambda_incident" {
  name        = "incident"
  name_prefix = null
  policy = jsonencode({
    Statement = [{
      Action   = "sns:Publish"
      Effect   = "Allow"
      Resource = "arn:aws:sns:eu-west-1:199329817097:securecare-alarms"
      Sid      = "PublishIncident"
      }, {
      Action   = ["logs:PutLogEvents", "logs:CreateLogStream"]
      Effect   = "Allow"
      Resource = "arn:aws:logs:eu-west-1:199329817097:log-group:/aws/lambda/securecare-incident:*"
      Sid      = "WriteOwnLogs"
    }]
    Version = "2012-10-17"
  })
  role = "securecare-incident-lambda"
}

# __generated__ by Terraform from "securecare-assignments-role:securecare-assignments-rolePolicy"
resource "aws_iam_role_policy" "securecare_assignments_role_securecare_assignments_rolepolicy" {
  name        = "securecare-assignments-rolePolicy"
  name_prefix = null
  policy = jsonencode({
    Statement = [{
      Action   = ["logs:CreateLogStream", "logs:PutLogEvents"]
      Effect   = "Allow"
      Resource = "arn:aws:logs:eu-west-1:199329817097:log-group:/aws/lambda/securecare-assignments:*"
      Sid      = "OwnLogs"
      }, {
      Action   = ["dynamodb:GetItem", "dynamodb:PutItem", "dynamodb:DeleteItem", "dynamodb:Query"]
      Effect   = "Allow"
      Resource = "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-assignments"
      Sid      = "AssignmentsBase"
      }, {
      Action   = "dynamodb:Query"
      Effect   = "Allow"
      Resource = "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-assignments/index/ByPatient"
      Sid      = "AssignmentsByPatient"
      }, {
      Action   = ["dynamodb:GetItem", "dynamodb:BatchGetItem"]
      Effect   = "Allow"
      Resource = "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-patients"
      Sid      = "PatientExistsAndHydration"
      }, {
      Action   = "cognito-idp:AdminGetUser"
      Effect   = "Allow"
      Resource = "arn:aws:cognito-idp:eu-west-1:199329817097:userpool/eu-west-1_S51fCYW5c"
      Sid      = "CliniciansHydration"
      }, {
      Action   = "dynamodb:PutItem"
      Effect   = "Allow"
      Resource = "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-audit"
      Sid      = "AuditAppendOnly"
    }]
    Version = "2012-10-17"
  })
  role = "securecare-assignments-role"
}

# __generated__ by Terraform from "securecare-records-execution:read-internal-token"
resource "aws_iam_role_policy" "securecare_records_execution_read_internal_token" {
  name        = "read-internal-token"
  name_prefix = null
  policy = jsonencode({
    Statement = [{
      Action   = "secretsmanager:GetSecretValue"
      Effect   = "Allow"
      Resource = "arn:aws:secretsmanager:eu-west-1:199329817097:secret:securecare/records/internal-token-gP6oU8"
    }]
    Version = "2012-10-17"
  })
  role = "securecare-records-execution"
}

# __generated__ by Terraform from "youssef-123/arn:aws:iam::aws:policy/AdministratorAccess"
resource "aws_iam_user_policy_attachment" "youssef_123_administratoraccess" {
  policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
  user       = "youssef-123"
}

# __generated__ by Terraform from "securecare-files-role:securecare-hydration-access"
resource "aws_iam_role_policy" "securecare_files_role_securecare_hydration_access" {
  name        = "securecare-hydration-access"
  name_prefix = null
  policy = jsonencode({
    Statement = [{
      Action   = ["dynamodb:BatchGetItem"]
      Effect   = "Allow"
      Resource = "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-patients"
      Sid      = "HydratePatientProfiles"
    }]
    Version = "2012-10-17"
  })
  role = "securecare-files-role"
}

# __generated__ by Terraform from "SecureCare-Frontend-Deploy-Policy:SecureCare-Frontend-S3-Deploy"
resource "aws_iam_role_policy" "securecare_frontend_deploy_policy_securecare_frontend_s3_deploy" {
  name        = "SecureCare-Frontend-S3-Deploy"
  name_prefix = null
  policy = jsonencode({
    Statement = [{
      Action   = ["s3:PutObject", "s3:GetObject", "s3:DeleteObject", "s3:ListBucket"]
      Effect   = "Allow"
      Resource = ["arn:aws:s3:::paylogistics-web-project-2026", "arn:aws:s3:::paylogistics-web-project-2026/*"]
      }, {
      Action   = "cloudfront:CreateInvalidation"
      Effect   = "Allow"
      Resource = "*"
    }]
    Version = "2012-10-17"
  })
  role = "SecureCare-Frontend-Deploy-Policy"
}

# __generated__ by Terraform from "saif-123/arn:aws:iam::aws:policy/AdministratorAccess"
resource "aws_iam_user_policy_attachment" "saif_123_administratoraccess" {
  policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
  user       = "saif-123"
}

# __generated__ by Terraform from "securecare-visit-notes-role:securecare-visit-notes-rolePolicy"
resource "aws_iam_role_policy" "securecare_visit_notes_role_securecare_visit_notes_rolepolicy" {
  name        = "securecare-visit-notes-rolePolicy"
  name_prefix = null
  policy = jsonencode({
    Statement = [{
      Action   = ["logs:CreateLogStream", "logs:PutLogEvents"]
      Effect   = "Allow"
      Resource = "arn:aws:logs:eu-west-1:199329817097:log-group:/aws/lambda/securecare-visit-notes:*"
      Sid      = "OwnLogs"
      }, {
      Action   = ["dynamodb:Query", "dynamodb:PutItem"]
      Effect   = "Allow"
      Resource = "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-visit-notes"
      Sid      = "VisitNotes"
      }, {
      Action   = "dynamodb:GetItem"
      Effect   = "Allow"
      Resource = "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-assignments"
      Sid      = "AssignmentCheck"
      }, {
      Action   = "dynamodb:PutItem"
      Effect   = "Allow"
      Resource = "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-audit"
      Sid      = "AuditAppendOnly"
    }]
    Version = "2012-10-17"
  })
  role = "securecare-visit-notes-role"
}

# __generated__ by Terraform from "securecare-audit-role:securecare-kms-access"
resource "aws_iam_role_policy" "securecare_audit_role_securecare_kms_access" {
  name        = "securecare-kms-access"
  name_prefix = null
  policy = jsonencode({
    Statement = [{
      Action   = ["kms:Decrypt", "kms:Encrypt", "kms:GenerateDataKey", "kms:DescribeKey"]
      Effect   = "Allow"
      Resource = "arn:aws:kms:eu-west-1:199329817097:key/a5a38cac-f23c-4cbc-8524-8b5de906cb82"
      Sid      = "AllowDynamoDBAndLambdaKMS"
    }]
    Version = "2012-10-17"
  })
  role = "securecare-audit-role"
}

# __generated__ by Terraform from "saif-123/arn:aws:iam::aws:policy/AWSBillingReadOnlyAccess"
resource "aws_iam_user_policy_attachment" "saif_123_awsbillingreadonlyaccess" {
  policy_arn = "arn:aws:iam::aws:policy/AWSBillingReadOnlyAccess"
  user       = "saif-123"
}

# __generated__ by Terraform from "youssef-123/arn:aws:iam::aws:policy/AWSBillingReadOnlyAccess"
resource "aws_iam_user_policy_attachment" "youssef_123_awsbillingreadonlyaccess" {
  policy_arn = "arn:aws:iam::aws:policy/AWSBillingReadOnlyAccess"
  user       = "youssef-123"
}

# __generated__ by Terraform from "securecare-cognito-sync-role:securecare-kms-access"
resource "aws_iam_role_policy" "securecare_cognito_sync_role_securecare_kms_access" {
  name        = "securecare-kms-access"
  name_prefix = null
  policy = jsonencode({
    Statement = [{
      Action   = ["kms:Decrypt", "kms:Encrypt", "kms:GenerateDataKey", "kms:DescribeKey"]
      Effect   = "Allow"
      Resource = "arn:aws:kms:eu-west-1:199329817097:key/a5a38cac-f23c-4cbc-8524-8b5de906cb82"
      Sid      = "AllowDynamoDBAndLambdaKMS"
    }]
    Version = "2012-10-17"
  })
  role = "securecare-cognito-sync-role"
}

# __generated__ by Terraform from "mahmoud-123/arn:aws:iam::aws:policy/AWSBillingReadOnlyAccess"
resource "aws_iam_user_policy_attachment" "mahmoud_123_awsbillingreadonlyaccess" {
  policy_arn = "arn:aws:iam::aws:policy/AWSBillingReadOnlyAccess"
  user       = "mahmoud-123"
}

# __generated__ by Terraform from "paylogistics-ecs-execution-role/arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
resource "aws_iam_role_policy_attachment" "paylogistics_ecs_execution_role_amazonecstaskexecutionrolepolicy" {
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
  role       = "paylogistics-ecs-execution-role"
}

# __generated__ by Terraform from "securecare-records-execution/arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
resource "aws_iam_role_policy_attachment" "securecare_records_execution_amazonecstaskexecutionrolepolicy" {
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
  role       = "securecare-records-execution"
}

# __generated__ by Terraform from "securecare-scanner-task:scanner-data-access"
resource "aws_iam_role_policy" "securecare_scanner_task_scanner_data_access" {
  name        = "scanner-data-access"
  name_prefix = null
  policy = jsonencode({
    Statement = [{
      Action   = ["s3:GetObject", "s3:DeleteObject"]
      Effect   = "Allow"
      Resource = "arn:aws:s3:::securecare-uploads-199329817097/*"
      Sid      = "ReadAndRemoveUploads"
      }, {
      Action   = "s3:ListBucket"
      Effect   = "Allow"
      Resource = "arn:aws:s3:::securecare-uploads-199329817097"
      Sid      = "TellMissingFromForbidden"
      }, {
      Action   = "s3:PutObject"
      Effect   = "Allow"
      Resource = ["arn:aws:s3:::securecare-quarantine-199329817097/*", "arn:aws:s3:::securecare-clean-199329817097/*"]
      Sid      = "WriteVerdictBuckets"
      }, {
      Action   = ["sqs:ReceiveMessage", "sqs:GetQueueAttributes", "sqs:DeleteMessage"]
      Effect   = "Allow"
      Resource = "arn:aws:sqs:eu-west-1:199329817097:securecare-scan"
      Sid      = "ReadQueue"
      }, {
      Action   = ["kms:GenerateDataKey", "kms:Decrypt"]
      Effect   = "Allow"
      Resource = "arn:aws:kms:eu-west-1:199329817097:key/a5a38cac-f23c-4cbc-8524-8b5de906cb82"
      Sid      = "UseBucketKey"
    }]
    Version = "2012-10-17"
  })
  role = "securecare-scanner-task"
}

# __generated__ by Terraform from "securecare-visit-notes-role:securecare-cursor-secret-access"
resource "aws_iam_role_policy" "securecare_visit_notes_role_securecare_cursor_secret_access" {
  name        = "securecare-cursor-secret-access"
  name_prefix = null
  policy = jsonencode({
    Statement = [{
      Action   = ["secretsmanager:GetSecretValue"]
      Effect   = "Allow"
      Resource = "arn:aws:secretsmanager:eu-west-1:199329817097:secret:securecare/records/internal-token-gP6oU8"
      Sid      = "AllowCursorHmacSecretRead"
    }]
    Version = "2012-10-17"
  })
  role = "securecare-visit-notes-role"
}

# __generated__ by Terraform from "youssef-123/arn:aws:iam::aws:policy/IAMUserChangePassword"
resource "aws_iam_user_policy_attachment" "youssef_123_iamuserchangepassword" {
  policy_arn = "arn:aws:iam::aws:policy/IAMUserChangePassword"
  user       = "youssef-123"
}

# __generated__ by Terraform from "securecare-appointments-role:securecare-cursor-secret-access"
resource "aws_iam_role_policy" "securecare_appointments_role_securecare_cursor_secret_access" {
  name        = "securecare-cursor-secret-access"
  name_prefix = null
  policy = jsonencode({
    Statement = [{
      Action   = ["secretsmanager:GetSecretValue"]
      Effect   = "Allow"
      Resource = "arn:aws:secretsmanager:eu-west-1:199329817097:secret:securecare/records/internal-token-gP6oU8"
      Sid      = "AllowCursorHmacSecretRead"
    }]
    Version = "2012-10-17"
  })
  role = "securecare-appointments-role"
}

# __generated__ by Terraform from "securecare-audit-role:securecare-audit-rolePolicy"
resource "aws_iam_role_policy" "securecare_audit_role_securecare_audit_rolepolicy" {
  name        = "securecare-audit-rolePolicy"
  name_prefix = null
  policy = jsonencode({
    Statement = [{
      Action   = ["logs:CreateLogStream", "logs:PutLogEvents"]
      Effect   = "Allow"
      Resource = "arn:aws:logs:eu-west-1:199329817097:log-group:/aws/lambda/securecare-audit:*"
      Sid      = "OwnLogs"
      }, {
      Action   = "dynamodb:Query"
      Effect   = "Allow"
      Resource = "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-audit"
      Sid      = "AuditReadBase"
      }, {
      Action   = "dynamodb:Query"
      Effect   = "Allow"
      Resource = "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-audit/index/ByDay"
      Sid      = "AuditReadByDay"
      }, {
      Action   = "dynamodb:PutItem"
      Effect   = "Allow"
      Resource = "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-audit"
      Sid      = "AuditAppendOnly"
    }]
    Version = "2012-10-17"
  })
  role = "securecare-audit-role"
}

# __generated__ by Terraform from "securecare-visit-notes-role:securecare-kms-access"
resource "aws_iam_role_policy" "securecare_visit_notes_role_securecare_kms_access" {
  name        = "securecare-kms-access"
  name_prefix = null
  policy = jsonencode({
    Statement = [{
      Action   = ["kms:Decrypt", "kms:Encrypt", "kms:GenerateDataKey", "kms:DescribeKey"]
      Effect   = "Allow"
      Resource = "arn:aws:kms:eu-west-1:199329817097:key/a5a38cac-f23c-4cbc-8524-8b5de906cb82"
      Sid      = "AllowDynamoDBAndLambdaKMS"
    }]
    Version = "2012-10-17"
  })
  role = "securecare-visit-notes-role"
}

# __generated__ by Terraform from "securecare-patients-role:securecare-least-privilege"
resource "aws_iam_role_policy" "securecare_patients_role_securecare_least_privilege" {
  name        = "securecare-least-privilege"
  name_prefix = null
  policy = jsonencode({
    Statement = [{
      Action   = ["logs:CreateLogStream", "logs:PutLogEvents"]
      Effect   = "Allow"
      Resource = "arn:aws:logs:eu-west-1:199329817097:log-group:/aws/lambda/securecare-patients:*"
      Sid      = "OwnLogs"
      }, {
      Action   = ["dynamodb:GetItem", "dynamodb:PutItem", "dynamodb:UpdateItem"]
      Effect   = "Allow"
      Resource = "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-patients"
      Sid      = "PatientProfile"
      }, {
      Action   = "dynamodb:PutItem"
      Effect   = "Allow"
      Resource = "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-audit"
      Sid      = "AuditAppendOnly"
    }]
    Version = "2012-10-17"
  })
  role = "securecare-patients-role"
}

# __generated__ by Terraform from "AMR-123/arn:aws:iam::aws:policy/AdministratorAccess"
resource "aws_iam_user_policy_attachment" "amr_123_administratoraccess" {
  policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
  user       = "AMR-123"
}

# __generated__ by Terraform from "AMR-123/arn:aws:iam::aws:policy/AWSBillingReadOnlyAccess"
resource "aws_iam_user_policy_attachment" "amr_123_awsbillingreadonlyaccess" {
  policy_arn = "arn:aws:iam::aws:policy/AWSBillingReadOnlyAccess"
  user       = "AMR-123"
}

# __generated__ by Terraform from "AMR-123/arn:aws:iam::aws:policy/IAMUserChangePassword"
resource "aws_iam_user_policy_attachment" "amr_123_iamuserchangepassword" {
  policy_arn = "arn:aws:iam::aws:policy/IAMUserChangePassword"
  user       = "AMR-123"
}

# __generated__ by Terraform from "securecare-files-role:securecare-files-rolePolicy"
resource "aws_iam_role_policy" "securecare_files_role_securecare_files_rolepolicy" {
  name        = "securecare-files-rolePolicy"
  name_prefix = null
  policy = jsonencode({
    Statement = [{
      Action   = ["logs:CreateLogStream", "logs:PutLogEvents"]
      Effect   = "Allow"
      Resource = "arn:aws:logs:eu-west-1:199329817097:log-group:/aws/lambda/securecare-files:*"
      Sid      = "OwnLogs"
      }, {
      Action   = ["dynamodb:GetItem", "dynamodb:PutItem", "dynamodb:Query", "dynamodb:UpdateItem"]
      Effect   = "Allow"
      Resource = "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-files"
      Sid      = "FileMetadata"
      }, {
      Action   = "dynamodb:Query"
      Effect   = "Allow"
      Resource = "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-files/index/ByPatient"
      Sid      = "FilesByPatient"
      }, {
      Action   = "dynamodb:GetItem"
      Effect   = "Allow"
      Resource = ["arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-patients", "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-assignments"]
      Sid      = "PatientAndAssignmentCheck"
      }, {
      Action   = "dynamodb:PutItem"
      Effect   = "Allow"
      Resource = "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-audit"
      Sid      = "AuditAppendOnly"
      }, {
      Action   = "s3:PutObject"
      Effect   = "Allow"
      Resource = "arn:aws:s3:::securecare-uploads-199329817097/patients/*"
      Sid      = "UploadObjects"
      }, {
      Action   = "s3:GetObject"
      Effect   = "Allow"
      Resource = "arn:aws:s3:::securecare-clean-199329817097/patients/*"
      Sid      = "DownloadCleanObjects"
      }, {
      Action   = ["kms:Decrypt", "kms:Encrypt", "kms:GenerateDataKey", "kms:DescribeKey"]
      Effect   = "Allow"
      Resource = "arn:aws:kms:eu-west-1:199329817097:key/a5a38cac-f23c-4cbc-8524-8b5de906cb82"
      Sid      = "S3KmsAccess"
    }]
    Version = "2012-10-17"
  })
  role = "securecare-files-role"
}

# __generated__ by Terraform from "securecare-audit-role:securecare-cursor-secret-access"
resource "aws_iam_role_policy" "securecare_audit_role_securecare_cursor_secret_access" {
  name        = "securecare-cursor-secret-access"
  name_prefix = null
  policy = jsonencode({
    Statement = [{
      Action   = ["secretsmanager:GetSecretValue"]
      Effect   = "Allow"
      Resource = "arn:aws:secretsmanager:eu-west-1:199329817097:secret:securecare/records/internal-token-gP6oU8"
      Sid      = "AllowCursorHmacSecretRead"
    }]
    Version = "2012-10-17"
  })
  role = "securecare-audit-role"
}

# __generated__ by Terraform from "securecare-cognito-sync-role:securecare-cognito-sync-rolePolicy"
resource "aws_iam_role_policy" "securecare_cognito_sync_role_securecare_cognito_sync_rolepolicy" {
  name        = "securecare-cognito-sync-rolePolicy"
  name_prefix = null
  policy = jsonencode({
    Statement = [{
      Action   = ["logs:CreateLogGroup", "logs:CreateLogStream", "logs:PutLogEvents"]
      Effect   = "Allow"
      Resource = "arn:aws:logs:eu-west-1:199329817097:*"
      Sid      = "OwnLogs"
      }, {
      Action   = "dynamodb:PutItem"
      Effect   = "Allow"
      Resource = "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-patients"
      Sid      = "InitPatientProfile"
      }, {
      Action   = "cognito-idp:AdminAddUserToGroup"
      Effect   = "Allow"
      Resource = "arn:aws:cognito-idp:eu-west-1:199329817097:userpool/eu-west-1_S51fCYW5c"
      Sid      = "AssignPatientGroup"
    }]
    Version = "2012-10-17"
  })
  role = "securecare-cognito-sync-role"
}

# __generated__ by Terraform from "securecare-appointments-role:securecare-appointments-rolePolicy"
resource "aws_iam_role_policy" "securecare_appointments_role_securecare_appointments_rolepolicy" {
  name        = "securecare-appointments-rolePolicy"
  name_prefix = null
  policy = jsonencode({
    Statement = [{
      Action   = ["logs:CreateLogStream", "logs:PutLogEvents"]
      Effect   = "Allow"
      Resource = "arn:aws:logs:eu-west-1:199329817097:log-group:/aws/lambda/securecare-appointments:*"
      Sid      = "OwnLogs"
      }, {
      Action   = ["dynamodb:GetItem", "dynamodb:PutItem", "dynamodb:UpdateItem"]
      Effect   = "Allow"
      Resource = "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-appointments"
      Sid      = "AppointmentItem"
      }, {
      Action   = "dynamodb:Query"
      Effect   = "Allow"
      Resource = ["arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-appointments/index/ByPatient", "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-appointments/index/ByDoctor", "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-appointments/index/ByDay"]
      Sid      = "AppointmentIndexes"
      }, {
      Action   = ["dynamodb:GetItem", "dynamodb:PutItem"]
      Effect   = "Allow"
      Resource = "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-assignments"
      Sid      = "AssignmentUpsertAndAtomicBooking"
      }, {
      Action   = ["dynamodb:GetItem", "dynamodb:BatchGetItem"]
      Effect   = "Allow"
      Resource = "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-patients"
      Sid      = "PatientNameHydration"
      }, {
      Action   = ["cognito-idp:ListUsersInGroup", "cognito-idp:AdminGetUser"]
      Effect   = "Allow"
      Resource = "arn:aws:cognito-idp:eu-west-1:199329817097:userpool/eu-west-1_S51fCYW5c"
      Sid      = "ClinicianDirectoryAndHydration"
      }, {
      Action   = "dynamodb:PutItem"
      Effect   = "Allow"
      Resource = "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-audit"
      Sid      = "AuditAppendOnly"
    }]
    Version = "2012-10-17"
  })
  role = "securecare-appointments-role"
}

# __generated__ by Terraform from "Boda-123/arn:aws:iam::aws:policy/AWSBillingReadOnlyAccess"
resource "aws_iam_user_policy_attachment" "boda_123_awsbillingreadonlyaccess" {
  policy_arn = "arn:aws:iam::aws:policy/AWSBillingReadOnlyAccess"
  user       = "Boda-123"
}

# __generated__ by Terraform from "securecare-patients-role-mvphlsm5/arn:aws:iam::199329817097:policy/service-role/AWSLambdaBasicExecutionRole-07a23b5b-6fa5-4a35-bad6-e33c212e1e9a"
resource "aws_iam_role_policy_attachment" "securecare_patients_role_mvphlsm5_awslambdabasicexecutionrole_07a23b5b_6fa5_4a35_bad6_e33c212e1e9a" {
  policy_arn = "arn:aws:iam::199329817097:policy/service-role/AWSLambdaBasicExecutionRole-07a23b5b-6fa5-4a35-bad6-e33c212e1e9a"
  role       = "securecare-patients-role-mvphlsm5"
}

# __generated__ by Terraform from "Boda-123/arn:aws:iam::aws:policy/IAMUserChangePassword"
resource "aws_iam_user_policy_attachment" "boda_123_iamuserchangepassword" {
  policy_arn = "arn:aws:iam::aws:policy/IAMUserChangePassword"
  user       = "Boda-123"
}

# __generated__ by Terraform from "saif-123/arn:aws:iam::aws:policy/IAMUserChangePassword"
resource "aws_iam_user_policy_attachment" "saif_123_iamuserchangepassword" {
  policy_arn = "arn:aws:iam::aws:policy/IAMUserChangePassword"
  user       = "saif-123"
}

# __generated__ by Terraform from "securecare-scanner-execution/arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
resource "aws_iam_role_policy_attachment" "securecare_scanner_execution_amazonecstaskexecutionrolepolicy" {
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
  role       = "securecare-scanner-execution"
}

# __generated__ by Terraform from "securecare-export-role:securecare-export-rolePolicy"
resource "aws_iam_role_policy" "securecare_export_role_securecare_export_rolepolicy" {
  name        = "securecare-export-rolePolicy"
  name_prefix = null
  policy = jsonencode({
    Statement = [{
      Action   = ["logs:CreateLogStream", "logs:PutLogEvents"]
      Effect   = "Allow"
      Resource = "arn:aws:logs:eu-west-1:199329817097:log-group:/aws/lambda/securecare-export:*"
      Sid      = "OwnLogs"
      }, {
      Action   = "dynamodb:GetItem"
      Effect   = "Allow"
      Resource = "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-patients"
      Sid      = "ReadOwnPatient"
      }, {
      Action   = "dynamodb:Query"
      Effect   = "Allow"
      Resource = "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-appointments/index/ByPatient"
      Sid      = "ReadPatientAppointments"
      }, {
      Action   = "dynamodb:Query"
      Effect   = "Allow"
      Resource = "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-visit-notes"
      Sid      = "ReadPatientNotes"
      }, {
      Action   = "dynamodb:Query"
      Effect   = "Allow"
      Resource = "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-files/index/ByPatient"
      Sid      = "ReadPatientFiles"
      }, {
      Action   = "dynamodb:Query"
      Effect   = "Allow"
      Resource = "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-audit"
      Sid      = "ReadPatientAudit"
      }, {
      Action   = "dynamodb:PutItem"
      Effect   = "Allow"
      Resource = "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-audit"
      Sid      = "AuditAppendOnly"
      }, {
      Action   = ["dynamodb:PutItem", "dynamodb:GetItem", "dynamodb:UpdateItem", "dynamodb:Query"]
      Effect   = "Allow"
      Resource = "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-data-requests"
      Sid      = "DataRequestsReadWrite"
    }]
    Version = "2012-10-17"
  })
  role = "securecare-export-role"
}

# __generated__ by Terraform from "securecare-visit-notes-role:securecare-hydration-access"
resource "aws_iam_role_policy" "securecare_visit_notes_role_securecare_hydration_access" {
  name        = "securecare-hydration-access"
  name_prefix = null
  policy = jsonencode({
    Statement = [{
      Action   = ["dynamodb:BatchGetItem", "dynamodb:GetItem"]
      Effect   = "Allow"
      Resource = "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-patients"
      Sid      = "HydratePatientProfiles"
      }, {
      Action   = ["cognito-idp:AdminGetUser"]
      Effect   = "Allow"
      Resource = "arn:aws:cognito-idp:eu-west-1:199329817097:userpool/eu-west-1_S51fCYW5c"
      Sid      = "HydrateClinicianNamesFromCognito"
    }]
    Version = "2012-10-17"
  })
  role = "securecare-visit-notes-role"
}

# __generated__ by Terraform
resource "aws_iam_openid_connect_provider" "token_actions_githubusercontent_com" {
  client_id_list = ["sts.amazonaws.com"]
  tags = {
    ProjectName = "SecureCare"
  }
  tags_all = {
    ProjectName = "SecureCare"
  }
  thumbprint_list = ["ab9d0263244dd0326eb67015705a667e79cfe998"]
  url             = "https://token.actions.githubusercontent.com"
}

# __generated__ by Terraform from "mahmoud-123/arn:aws:iam::aws:policy/IAMUserChangePassword"
resource "aws_iam_user_policy_attachment" "mahmoud_123_iamuserchangepassword" {
  policy_arn = "arn:aws:iam::aws:policy/IAMUserChangePassword"
  user       = "mahmoud-123"
}

# __generated__ by Terraform from "SecureCare-Backend-Infra-Role/arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPowerUser"
resource "aws_iam_role_policy_attachment" "securecare_backend_infra_role_amazonec2containerregistrypoweruser" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPowerUser"
  role       = "SecureCare-Backend-Infra-Role"
}

# __generated__ by Terraform from "SecureCare-Lambda-Deploy-And-Update-Role:SecureCare-Lambda-Deploy-Update-Policy"
resource "aws_iam_role_policy" "securecare_lambda_deploy_and_update_role_securecare_lambda_deploy_update_policy" {
  name        = "SecureCare-Lambda-Deploy-Update-Policy"
  name_prefix = null
  policy = jsonencode({
    Statement = [{
      Action   = ["lambda:UpdateFunctionCode", "lambda:GetFunctionConfiguration"]
      Effect   = "Allow"
      Resource = "arn:aws:lambda:eu-west-1:199329817097:function:securecare-*"
      Sid      = "DeployAndUpdateSecureCareLambdas"
    }]
    Version = "2012-10-17"
  })
  role = "SecureCare-Lambda-Deploy-And-Update-Role"
}

# __generated__ by Terraform from "securecare-erase-role:securecare-erase-rolePolicy"
resource "aws_iam_role_policy" "securecare_erase_role_securecare_erase_rolepolicy" {
  name        = "securecare-erase-rolePolicy"
  name_prefix = null
  policy = jsonencode({
    Statement = [{
      Action   = ["logs:CreateLogStream", "logs:PutLogEvents"]
      Effect   = "Allow"
      Resource = "arn:aws:logs:eu-west-1:199329817097:log-group:/aws/lambda/securecare-erase:*"
      Sid      = "OwnLogs"
      }, {
      Action   = "dynamodb:DeleteItem"
      Effect   = "Allow"
      Resource = "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-patients"
      Sid      = "DeletePatientProfile"
      }, {
      Action   = ["dynamodb:Query", "dynamodb:DeleteItem"]
      Effect   = "Allow"
      Resource = ["arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-appointments", "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-appointments/index/ByPatient"]
      Sid      = "DeleteAppointments"
      }, {
      Action   = ["dynamodb:Query", "dynamodb:DeleteItem"]
      Effect   = "Allow"
      Resource = "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-visit-notes"
      Sid      = "DeleteVisitNotes"
      }, {
      Action   = ["dynamodb:Query", "dynamodb:DeleteItem"]
      Effect   = "Allow"
      Resource = ["arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-files", "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-files/index/ByPatient"]
      Sid      = "DeleteFilesMetadata"
      }, {
      Action   = ["dynamodb:Query", "dynamodb:DeleteItem"]
      Effect   = "Allow"
      Resource = ["arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-assignments", "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-assignments/index/ByPatient"]
      Sid      = "DeleteAssignments"
      }, {
      Action   = "s3:DeleteObject"
      Effect   = "Allow"
      Resource = ["arn:aws:s3:::securecare-uploads-199329817097/patients/*", "arn:aws:s3:::securecare-clean-199329817097/patients/*"]
      Sid      = "DeleteS3Objects"
      }, {
      Action   = "dynamodb:PutItem"
      Effect   = "Allow"
      Resource = "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-audit"
      Sid      = "AuditAppendOnly"
      }, {
      Action   = ["dynamodb:PutItem", "dynamodb:GetItem", "dynamodb:UpdateItem", "dynamodb:Query"]
      Effect   = "Allow"
      Resource = "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-data-requests"
      Sid      = "DataRequestsReadWrite"
    }]
    Version = "2012-10-17"
  })
  role = "securecare-erase-role"
}

# __generated__ by Terraform from "securecare-patients-role:securecare-kms-access"
resource "aws_iam_role_policy" "securecare_patients_role_securecare_kms_access" {
  name        = "securecare-kms-access"
  name_prefix = null
  policy = jsonencode({
    Statement = [{
      Action   = ["kms:Decrypt", "kms:Encrypt", "kms:GenerateDataKey", "kms:DescribeKey"]
      Effect   = "Allow"
      Resource = "arn:aws:kms:eu-west-1:199329817097:key/a5a38cac-f23c-4cbc-8524-8b5de906cb82"
      Sid      = "AllowDynamoDBAndLambdaKMS"
    }]
    Version = "2012-10-17"
  })
  role = "securecare-patients-role"
}

# __generated__ by Terraform from "LambdaDynamoDBPaymentVaultRole:LambdaDynamoDBPaymentVaultRolePolicy"
resource "aws_iam_role_policy" "lambdadynamodbpaymentvaultrole_lambdadynamodbpaymentvaultrolepolicy" {
  name        = "LambdaDynamoDBPaymentVaultRolePolicy"
  name_prefix = null
  policy = jsonencode({
    Statement = [{
      Action   = ["dynamodb:GetItem", "dynamodb:PutItem", "dynamodb:UpdateItem", "dynamodb:Query"]
      Effect   = "Allow"
      Resource = ["arn:aws:dynamodb:*:*:table/PaymentVault", "arn:aws:dynamodb:*:*:table/PaymentVault/index/*"]
      }, {
      Action   = ["logs:CreateLogGroup", "logs:CreateLogStream", "logs:PutLogEvents"]
      Effect   = "Allow"
      Resource = "*"
    }]
    Version = "2012-10-17"
  })
  role = "LambdaDynamoDBPaymentVaultRole"
}

# __generated__ by Terraform from "securecare-appointments-role:securecare-kms-access"
resource "aws_iam_role_policy" "securecare_appointments_role_securecare_kms_access" {
  name        = "securecare-kms-access"
  name_prefix = null
  policy = jsonencode({
    Statement = [{
      Action   = ["kms:Decrypt", "kms:Encrypt", "kms:GenerateDataKey", "kms:DescribeKey"]
      Effect   = "Allow"
      Resource = "arn:aws:kms:eu-west-1:199329817097:key/a5a38cac-f23c-4cbc-8524-8b5de906cb82"
      Sid      = "AllowDynamoDBAndLambdaKMS"
    }]
    Version = "2012-10-17"
  })
  role = "securecare-appointments-role"
}

# __generated__ by Terraform from "securecare-export-role:securecare-kms-access"
resource "aws_iam_role_policy" "securecare_export_role_securecare_kms_access" {
  name        = "securecare-kms-access"
  name_prefix = null
  policy = jsonencode({
    Statement = [{
      Action   = ["kms:Decrypt", "kms:Encrypt", "kms:GenerateDataKey", "kms:DescribeKey"]
      Effect   = "Allow"
      Resource = "arn:aws:kms:eu-west-1:199329817097:key/a5a38cac-f23c-4cbc-8524-8b5de906cb82"
      Sid      = "AllowDynamoDBAndLambdaKMS"
    }]
    Version = "2012-10-17"
  })
  role = "securecare-export-role"
}

# __generated__ by Terraform from "Boda-123/arn:aws:iam::aws:policy/AdministratorAccess"
resource "aws_iam_user_policy_attachment" "boda_123_administratoraccess" {
  policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
  user       = "Boda-123"
}

# __generated__ by Terraform from "securecare-assignments-role:securecare-kms-access"
resource "aws_iam_role_policy" "securecare_assignments_role_securecare_kms_access" {
  name        = "securecare-kms-access"
  name_prefix = null
  policy = jsonencode({
    Statement = [{
      Action   = ["kms:Decrypt", "kms:Encrypt", "kms:GenerateDataKey", "kms:DescribeKey"]
      Effect   = "Allow"
      Resource = "arn:aws:kms:eu-west-1:199329817097:key/a5a38cac-f23c-4cbc-8524-8b5de906cb82"
      Sid      = "AllowDynamoDBAndLambdaKMS"
    }]
    Version = "2012-10-17"
  })
  role = "securecare-assignments-role"
}

# __generated__ by Terraform from "securecare-assignments-role:securecare-cursor-secret-access"
resource "aws_iam_role_policy" "securecare_assignments_role_securecare_cursor_secret_access" {
  name        = "securecare-cursor-secret-access"
  name_prefix = null
  policy = jsonencode({
    Statement = [{
      Action   = ["secretsmanager:GetSecretValue"]
      Effect   = "Allow"
      Resource = "arn:aws:secretsmanager:eu-west-1:199329817097:secret:securecare/records/internal-token-gP6oU8"
      Sid      = "AllowCursorHmacSecretRead"
    }]
    Version = "2012-10-17"
  })
  role = "securecare-assignments-role"
}

# __generated__ by Terraform from "securecare-erase-role:securecare-kms-access"
resource "aws_iam_role_policy" "securecare_erase_role_securecare_kms_access" {
  name        = "securecare-kms-access"
  name_prefix = null
  policy = jsonencode({
    Statement = [{
      Action   = ["kms:Decrypt", "kms:Encrypt", "kms:GenerateDataKey", "kms:DescribeKey"]
      Effect   = "Allow"
      Resource = "arn:aws:kms:eu-west-1:199329817097:key/a5a38cac-f23c-4cbc-8524-8b5de906cb82"
      Sid      = "AllowDynamoDBAndLambdaKMS"
    }]
    Version = "2012-10-17"
  })
  role = "securecare-erase-role"
}

# __generated__ by Terraform from "securecare-records-task:records-data-access"
resource "aws_iam_role_policy" "securecare_records_task_records_data_access" {
  name        = "records-data-access"
  name_prefix = null
  policy = jsonencode({
    Statement = [{
      Action   = ["dynamodb:Query", "dynamodb:PutItem", "dynamodb:GetItem"]
      Effect   = "Allow"
      Resource = "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-visit-notes"
      Sid      = "Notes"
      }, {
      Action   = "dynamodb:PutItem"
      Effect   = "Allow"
      Resource = ["arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-audit/index/*", "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-audit"]
      Sid      = "AuditWriteOnly"
      }, {
      Action   = "dynamodb:GetItem"
      Effect   = "Allow"
      Resource = ["arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-assignments/index/*", "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-assignments"]
      Sid      = "AssignmentsReadOnly"
      }, {
      Action   = "dynamodb:DescribeTable"
      Effect   = "Allow"
      Resource = ["arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-visit-notes", "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-audit", "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-assignments"]
      Sid      = "ReadinessCheck"
      }, {
      Action   = ["kms:GenerateDataKey", "kms:DescribeKey", "kms:Decrypt"]
      Effect   = "Allow"
      Resource = "arn:aws:kms:eu-west-1:199329817097:key/a5a38cac-f23c-4cbc-8524-8b5de906cb82"
      Sid      = "UseTableKey"
    }]
    Version = "2012-10-17"
  })
  role = "securecare-records-task"
}

# __generated__ by Terraform from "securecare-files-role:securecare-cursor-secret-access"
resource "aws_iam_role_policy" "securecare_files_role_securecare_cursor_secret_access" {
  name        = "securecare-cursor-secret-access"
  name_prefix = null
  policy = jsonencode({
    Statement = [{
      Action   = ["secretsmanager:GetSecretValue"]
      Effect   = "Allow"
      Resource = "arn:aws:secretsmanager:eu-west-1:199329817097:secret:securecare/records/internal-token-gP6oU8"
      Sid      = "AllowCursorHmacSecretRead"
    }]
    Version = "2012-10-17"
  })
  role = "securecare-files-role"
}
