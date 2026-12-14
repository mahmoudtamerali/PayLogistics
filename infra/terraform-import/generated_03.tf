# __generated__ by Terraform
# Please review these resources and move them into your main configuration files.

# __generated__ by Terraform from "mahmoud-123"
resource "aws_iam_user" "mahmoud_123" {
  force_destroy        = null
  name                 = "mahmoud-123"
  path                 = "/"
  permissions_boundary = null
  tags = {
    REDACTED_ACCESS_KEY_ID = "Mahmoud CLI Access Key"
  }
  tags_all = {
    REDACTED_ACCESS_KEY_ID = "Mahmoud CLI Access Key"
  }
}

# __generated__ by Terraform from "SecureCare-Backend-Infra-Role"
resource "aws_iam_role" "securecare_backend_infra_role" {
  assume_role_policy = jsonencode({
    Statement = [{
      Action = "sts:AssumeRoleWithWebIdentity"
      Condition = {
        StringEquals = {
          "token.actions.githubusercontent.com:aud" = "sts.amazonaws.com"
          "token.actions.githubusercontent.com:sub" = "repo:mahmoudtamerali@144492568/PayLogistics@1415315181:ref:refs/heads/main"
        }
      }
      Effect = "Allow"
      Principal = {
        Federated = "arn:aws:iam::199329817097:oidc-provider/token.actions.githubusercontent.com"
      }
    }]
    Version = "2012-10-17"
  })
  description           = "Least-privilege OIDC deployment role for SecureCare (repo: mahmoudtamerali/PlayLogistics) used by GitHub Actions to push container images to Amazon ECR and manage backend/infrastructure deployments without static AWS keys."
  force_detach_policies = false
  max_session_duration  = 3600
  name                  = "SecureCare-Backend-Infra-Role"
  name_prefix           = null
  path                  = "/"
  permissions_boundary  = null
  tags = {
    ProjectName = "SecureCare"
  }
  tags_all = {
    ProjectName = "SecureCare"
  }
}

# __generated__ by Terraform from "securecare-patients-role-mvphlsm5"
resource "aws_iam_role" "securecare_patients_role_mvphlsm5" {
  assume_role_policy = jsonencode({
    Statement = [{
      Action = "sts:AssumeRole"
      Effect = "Allow"
      Principal = {
        Service = "lambda.amazonaws.com"
      }
    }]
    Version = "2012-10-17"
  })
  description           = null
  force_detach_policies = false
  max_session_duration  = 3600
  name                  = "securecare-patients-role-mvphlsm5"
  name_prefix           = null
  path                  = "/service-role/"
  permissions_boundary  = null
  tags                  = {}
  tags_all              = {}
}

# __generated__ by Terraform from "securecare-records-execution"
resource "aws_iam_role" "securecare_records_execution" {
  assume_role_policy = jsonencode({
    Statement = [{
      Action = "sts:AssumeRole"
      Condition = {
        StringEquals = {
          "aws:SourceAccount" = "199329817097"
        }
      }
      Effect = "Allow"
      Principal = {
        Service = "ecs-tasks.amazonaws.com"
      }
    }]
    Version = "2012-10-17"
  })
  description           = null
  force_detach_policies = false
  max_session_duration  = 3600
  name                  = "securecare-records-execution"
  name_prefix           = null
  path                  = "/"
  permissions_boundary  = null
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

# __generated__ by Terraform from "securecare-erase-role"
resource "aws_iam_role" "securecare_erase_role" {
  assume_role_policy = jsonencode({
    Statement = [{
      Action = "sts:AssumeRole"
      Effect = "Allow"
      Principal = {
        Service = "lambda.amazonaws.com"
      }
    }]
    Version = "2012-10-17"
  })
  description           = "Allows Lambda functions to call AWS services on your behalf."
  force_detach_policies = false
  max_session_duration  = 3600
  name                  = "securecare-erase-role"
  name_prefix           = null
  path                  = "/"
  permissions_boundary  = null
  tags                  = {}
  tags_all              = {}
}

# __generated__ by Terraform from "securecare-scanner-task"
resource "aws_iam_role" "securecare_scanner_task" {
  assume_role_policy = jsonencode({
    Statement = [{
      Action = "sts:AssumeRole"
      Condition = {
        StringEquals = {
          "aws:SourceAccount" = "199329817097"
        }
      }
      Effect = "Allow"
      Principal = {
        Service = "ecs-tasks.amazonaws.com"
      }
    }]
    Version = "2012-10-17"
  })
  description           = null
  force_detach_policies = false
  max_session_duration  = 3600
  name                  = "securecare-scanner-task"
  name_prefix           = null
  path                  = "/"
  permissions_boundary  = null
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

# __generated__ by Terraform from "securecare-assignments-role"
resource "aws_iam_role" "securecare_assignments_role" {
  assume_role_policy = jsonencode({
    Statement = [{
      Action = "sts:AssumeRole"
      Effect = "Allow"
      Principal = {
        Service = "lambda.amazonaws.com"
      }
    }]
    Version = "2012-10-17"
  })
  description           = "Allows Lambda functions to call AWS services on your behalf."
  force_detach_policies = false
  max_session_duration  = 3600
  name                  = "securecare-assignments-role"
  name_prefix           = null
  path                  = "/"
  permissions_boundary  = null
  tags                  = {}
  tags_all              = {}
}

# __generated__ by Terraform from "AMR-123"
resource "aws_iam_user" "amr_123" {
  force_destroy        = null
  name                 = "AMR-123"
  path                 = "/"
  permissions_boundary = null
  tags                 = {}
  tags_all             = {}
}

# __generated__ by Terraform from "securecare-cognito-sync-role"
resource "aws_iam_role" "securecare_cognito_sync_role" {
  assume_role_policy = jsonencode({
    Statement = [{
      Action = "sts:AssumeRole"
      Effect = "Allow"
      Principal = {
        Service = "lambda.amazonaws.com"
      }
    }]
    Version = "2012-10-17"
  })
  description           = "Allows Lambda functions to call AWS services on your behalf."
  force_detach_policies = false
  max_session_duration  = 3600
  name                  = "securecare-cognito-sync-role"
  name_prefix           = null
  path                  = "/"
  permissions_boundary  = null
  tags                  = {}
  tags_all              = {}
}

# __generated__ by Terraform from "securecare-export-role"
resource "aws_iam_role" "securecare_export_role" {
  assume_role_policy = jsonencode({
    Statement = [{
      Action = "sts:AssumeRole"
      Effect = "Allow"
      Principal = {
        Service = "lambda.amazonaws.com"
      }
    }]
    Version = "2012-10-17"
  })
  description           = "Allows Lambda functions to call AWS services on your behalf."
  force_detach_policies = false
  max_session_duration  = 3600
  name                  = "securecare-export-role"
  name_prefix           = null
  path                  = "/"
  permissions_boundary  = null
  tags                  = {}
  tags_all              = {}
}

# __generated__ by Terraform from "securecare-patients-role"
resource "aws_iam_role" "securecare_patients_role" {
  assume_role_policy = jsonencode({
    Statement = [{
      Action = "sts:AssumeRole"
      Effect = "Allow"
      Principal = {
        Service = "lambda.amazonaws.com"
      }
    }]
    Version = "2012-10-17"
  })
  description           = "Allows Lambda functions to call AWS services on your behalf."
  force_detach_policies = false
  max_session_duration  = 3600
  name                  = "securecare-patients-role"
  name_prefix           = null
  path                  = "/"
  permissions_boundary  = null
  tags                  = {}
  tags_all              = {}
}

# __generated__ by Terraform from "securecare-records-task"
resource "aws_iam_role" "securecare_records_task" {
  assume_role_policy = jsonencode({
    Statement = [{
      Action = "sts:AssumeRole"
      Condition = {
        StringEquals = {
          "aws:SourceAccount" = "199329817097"
        }
      }
      Effect = "Allow"
      Principal = {
        Service = "ecs-tasks.amazonaws.com"
      }
    }]
    Version = "2012-10-17"
  })
  description           = null
  force_detach_policies = false
  max_session_duration  = 3600
  name                  = "securecare-records-task"
  name_prefix           = null
  path                  = "/"
  permissions_boundary  = null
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

# __generated__ by Terraform from "youssef-123"
resource "aws_iam_user" "youssef_123" {
  force_destroy        = null
  name                 = "youssef-123"
  path                 = "/"
  permissions_boundary = null
  tags                 = {}
  tags_all             = {}
}

# __generated__ by Terraform from "saif-123"
resource "aws_iam_user" "saif_123" {
  force_destroy        = null
  name                 = "saif-123"
  path                 = "/"
  permissions_boundary = null
  tags                 = {}
  tags_all             = {}
}

# __generated__ by Terraform from "SecureCare-Lambda-Deploy-And-Update-Role"
resource "aws_iam_role" "securecare_lambda_deploy_and_update_role" {
  assume_role_policy = jsonencode({
    Statement = [{
      Action = "sts:AssumeRoleWithWebIdentity"
      Condition = {
        StringEquals = {
          "token.actions.githubusercontent.com:aud" = "sts.amazonaws.com"
          "token.actions.githubusercontent.com:sub" = "repo:mahmoudtamerali@144492568/PayLogistics@1415315181:ref:refs/heads/main"
        }
      }
      Effect = "Allow"
      Principal = {
        Federated = "arn:aws:iam::199329817097:oidc-provider/token.actions.githubusercontent.com"
      }
    }]
    Version = "2012-10-17"
  })
  description           = "GitHub Actions OIDC role to deploy and update SecureCare Lambda functions in eu-west-1"
  force_detach_policies = false
  max_session_duration  = 3600
  name                  = "SecureCare-Lambda-Deploy-And-Update-Role"
  name_prefix           = null
  path                  = "/"
  permissions_boundary  = null
  tags                  = {}
  tags_all              = {}
}

# __generated__ by Terraform from "Boda-123"
resource "aws_iam_user" "boda_123" {
  force_destroy        = null
  name                 = "Boda-123"
  path                 = "/"
  permissions_boundary = null
  tags                 = {}
  tags_all             = {}
}

# __generated__ by Terraform from "securecare-visit-notes-role"
resource "aws_iam_role" "securecare_visit_notes_role" {
  assume_role_policy = jsonencode({
    Statement = [{
      Action = "sts:AssumeRole"
      Effect = "Allow"
      Principal = {
        Service = "lambda.amazonaws.com"
      }
    }]
    Version = "2012-10-17"
  })
  description           = "Allows Lambda functions to call AWS services on your behalf."
  force_detach_policies = false
  max_session_duration  = 3600
  name                  = "securecare-visit-notes-role"
  name_prefix           = null
  path                  = "/"
  permissions_boundary  = null
  tags                  = {}
  tags_all              = {}
}

# __generated__ by Terraform from "LambdaDynamoDBPaymentVaultRole"
resource "aws_iam_role" "lambdadynamodbpaymentvaultrole" {
  assume_role_policy = jsonencode({
    Statement = [{
      Action = "sts:AssumeRole"
      Effect = "Allow"
      Principal = {
        Service = "lambda.amazonaws.com"
      }
    }]
    Version = "2012-10-17"
  })
  description           = "Allows Lambda functions to call AWS services on your behalf."
  force_detach_policies = false
  max_session_duration  = 3600
  name                  = "LambdaDynamoDBPaymentVaultRole"
  name_prefix           = null
  path                  = "/"
  permissions_boundary  = null
  tags                  = {}
  tags_all              = {}
}

# __generated__ by Terraform from "securecare-appointments-role"
resource "aws_iam_role" "securecare_appointments_role" {
  assume_role_policy = jsonencode({
    Statement = [{
      Action = "sts:AssumeRole"
      Effect = "Allow"
      Principal = {
        Service = "lambda.amazonaws.com"
      }
    }]
    Version = "2012-10-17"
  })
  description           = "Allows Lambda functions to call AWS services on your behalf."
  force_detach_policies = false
  max_session_duration  = 3600
  name                  = "securecare-appointments-role"
  name_prefix           = null
  path                  = "/"
  permissions_boundary  = null
  tags                  = {}
  tags_all              = {}
}

# __generated__ by Terraform from "securecare-scanner-execution"
resource "aws_iam_role" "securecare_scanner_execution" {
  assume_role_policy = jsonencode({
    Statement = [{
      Action = "sts:AssumeRole"
      Condition = {
        StringEquals = {
          "aws:SourceAccount" = "199329817097"
        }
      }
      Effect = "Allow"
      Principal = {
        Service = "ecs-tasks.amazonaws.com"
      }
    }]
    Version = "2012-10-17"
  })
  description           = null
  force_detach_policies = false
  max_session_duration  = 3600
  name                  = "securecare-scanner-execution"
  name_prefix           = null
  path                  = "/"
  permissions_boundary  = null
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

# __generated__ by Terraform from "securecare-incident-lambda"
resource "aws_iam_role" "securecare_incident_lambda" {
  assume_role_policy = jsonencode({
    Statement = [{
      Action = "sts:AssumeRole"
      Effect = "Allow"
      Principal = {
        Service = "lambda.amazonaws.com"
      }
    }]
    Version = "2012-10-17"
  })
  description           = null
  force_detach_policies = false
  max_session_duration  = 3600
  name                  = "securecare-incident-lambda"
  name_prefix           = null
  path                  = "/"
  permissions_boundary  = null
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

# __generated__ by Terraform from "arn:aws:iam::199329817097:policy/service-role/AWSLambdaBasicExecutionRole-07a23b5b-6fa5-4a35-bad6-e33c212e1e9a"
resource "aws_iam_policy" "lambda_basic_execution_console" {
  delay_after_policy_creation_in_ms = null
  description                       = null
  name                              = "AWSLambdaBasicExecutionRole-07a23b5b-6fa5-4a35-bad6-e33c212e1e9a"
  name_prefix                       = null
  path                              = "/service-role/"
  policy = jsonencode({
    Statement = [{
      Action   = "logs:CreateLogGroup"
      Effect   = "Allow"
      Resource = "arn:aws:logs:eu-west-1:199329817097:*"
      }, {
      Action   = ["logs:CreateLogStream", "logs:PutLogEvents"]
      Effect   = "Allow"
      Resource = ["arn:aws:logs:eu-west-1:199329817097:log-group:/aws/lambda/securecare-patients:*"]
    }]
    Version = "2012-10-17"
  })
  tags     = {}
  tags_all = {}
}

# __generated__ by Terraform from "SecureCare-Frontend-Deploy-Policy"
resource "aws_iam_role" "securecare_frontend_deploy_policy" {
  assume_role_policy = jsonencode({
    Statement = [{
      Action = "sts:AssumeRoleWithWebIdentity"
      Condition = {
        StringEquals = {
          "token.actions.githubusercontent.com:aud" = "sts.amazonaws.com"
          "token.actions.githubusercontent.com:sub" = "repo:mahmoudtamerali@144492568/PayLogistics@1415315181:ref:refs/heads/main"
        }
      }
      Effect = "Allow"
      Principal = {
        Federated = "arn:aws:iam::199329817097:oidc-provider/token.actions.githubusercontent.com"
      }
    }]
    Version = "2012-10-17"
  })
  description           = "Least-privilege OIDC deployment role for SecureCare frontend pipeline (repo: mahmoudtamerali/PlayLogistics) to sync static files to S3 and invalidate CloudFront cache."
  force_detach_policies = false
  max_session_duration  = 3600
  name                  = "SecureCare-Frontend-Deploy-Policy"
  name_prefix           = null
  path                  = "/"
  permissions_boundary  = null
  tags = {
    ProjectName = "SecureCare"
  }
  tags_all = {
    ProjectName = "SecureCare"
  }
}

# __generated__ by Terraform from "paylogistics-ecs-execution-role"
resource "aws_iam_role" "paylogistics_ecs_execution_role" {
  assume_role_policy = jsonencode({
    Statement = [{
      Action = "sts:AssumeRole"
      Effect = "Allow"
      Principal = {
        Service = "ecs-tasks.amazonaws.com"
      }
    }]
    Version = "2012-10-17"
  })
  description           = null
  force_detach_policies = false
  max_session_duration  = 3600
  name                  = "paylogistics-ecs-execution-role"
  name_prefix           = null
  path                  = "/"
  permissions_boundary  = null
  tags = {
    Name = "paylogistics-ecs-execution-role"
  }
  tags_all = {
    Name = "paylogistics-ecs-execution-role"
  }
}

# __generated__ by Terraform from "securecare-files-role"
resource "aws_iam_role" "securecare_files_role" {
  assume_role_policy = jsonencode({
    Statement = [{
      Action = "sts:AssumeRole"
      Effect = "Allow"
      Principal = {
        Service = "lambda.amazonaws.com"
      }
    }]
    Version = "2012-10-17"
  })
  description           = "Allows Lambda functions to call AWS services on your behalf."
  force_detach_policies = false
  max_session_duration  = 3600
  name                  = "securecare-files-role"
  name_prefix           = null
  path                  = "/"
  permissions_boundary  = null
  tags                  = {}
  tags_all              = {}
}

# __generated__ by Terraform from "securecare-audit-role"
resource "aws_iam_role" "securecare_audit_role" {
  assume_role_policy = jsonencode({
    Statement = [{
      Action = "sts:AssumeRole"
      Effect = "Allow"
      Principal = {
        Service = "lambda.amazonaws.com"
      }
    }]
    Version = "2012-10-17"
  })
  description           = "Allows Lambda functions to call AWS services on your behalf."
  force_detach_policies = false
  max_session_duration  = 3600
  name                  = "securecare-audit-role"
  name_prefix           = null
  path                  = "/"
  permissions_boundary  = null
  tags                  = {}
  tags_all              = {}
}
