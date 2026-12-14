# AWS to Terraform Import (Account `199329817097`, `eu-west-1`)

Reverse-engineered Terraform configuration and `import` blocks covering `520` live AWS resources across stages `01`–`06e`:

| Stage | Import Blocks | Generated Resources | Scope |
| --- | --- | --- | --- |
| `01` | `01_network.tf` | `generated_01.tf` | VPCs, subnets, IGWs, route tables, security groups & VPC endpoints |
| `02` | `02_data_messaging.tf` | `generated_02.tf` | DynamoDB tables, SQS queues, KMS keys & Secrets Manager secret |
| `03` | `03_iam.tf` | `generated_03.tf` | IAM users & execution/service/OIDC roles |
| `04` | `04_compute.tf` | `generated_04.tf` | Lambdas, ECS clusters/services, ALBs, target groups & ECR repos |
| `05` | `05_edge_monitoring.tf` | `generated_05.tf` | CloudFront, WAFv2, API Gateway REST API, CloudWatch & Cognito User Pool |
| `06a` | `06a_s3_settings.tf` | `generated_06a.tf` | S3 bucket policies, encryption, lifecycle rules & event notifications |
| `06b` | `06b_iam.tf` | `generated_06b.tf` | IAM inline policies & role/user policy attachments |
| `06c` | `06c_lambda_events_cognito_keys_edge.tf` | `generated_06c.tf` | Lambda permissions/mappings, Cognito client/domain, KMS aliases & CF policies |
| `06d` | `06d_api_gateway.tf` | `generated_06d.tf` | API Gateway resources, methods, integrations, models & `dev` stage |
| `06e` | `06e_ecs_task_definitions.tf` | `generated_06e.tf` | ECS Fargate task definitions |

## Usage

Run Terraform inside this folder (requires AWS credentials for account `199329817097`):

```bash
terraform init
terraform plan
```

- **Helper scripts:** `find_child_resources.py` discovers linked child resources (`review_notes.txt`), and `fix_generated.py` / `fix_generated_04.py` / `fix_generated_05.py` clean up provider-generated nulls/empty blocks.
- **Lambda placeholders (`generated_04.tf`):** Zip-packaged Lambdas reference `placeholder.zip` with `lifecycle { ignore_changes = [filename, source_code_hash] }` so Terraform manages function configuration without overwriting deployed code.

## Left Out & Sanitized on Purpose

- Default VPC, default subnets/IGW/route table/security groups, main route tables of the two VPCs, AWS service-linked roles, secret values, IAM keys/passwords, and live data (S3 objects, DynamoDB items, ECR images).
- Local Terraform artifacts excluded from Git: `.terraform/` provider cache, `*.tfstate*`, `stage.tfplan`, `.bak` backups, and duplicate staging copies.
- The IAM user tag key on `aws_iam_user.mahmoud_123` in `generated_03.tf` is redacted (`REDACTED_ACCESS_KEY_ID`) to avoid committing an AWS access key ID pattern.

## Check Before Applying

- Log groups `/aws/lambda/PaymentChargeService`, `/aws/lambda/ShipmentTrackingService`, and `/aws/lambda/securecare-probe` have no matching function (likely leftovers).
- Apply only if `terraform plan` reports `0 to destroy` and `0 to add` (check every update line for `must be replaced`).
- Never commit `.tfstate` or `.tfplan` files.
