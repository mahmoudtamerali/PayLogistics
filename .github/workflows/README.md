# GitHub Actions workflow status

Status checked on 2026-12-04. This file tracks the finalized GitHub Actions
DevSecOps pipeline, its AWS resources, and Phase 1 tasks. CI/CD is intentionally
decoupled from Terraform provisioning: `infra/` is separate infrastructure feature
work and is not wired into the deployment pipelines. Checkov remains in
`security-scan.yml` as report-only (`--soft-fail`) to preserve that boundary.
A successful workflow run confirms that run completed, not that the service is
currently healthy.

## Phase 1 task tracker (T05–T34)

Statuses are based on checked-in files and the Actions runs reviewed on 2026-11-30.
`Done` is used only when the deliverable has evidence. `Waiting` and `Blocked` identify
external approvals, actions, or proof still needed. Terraform provisioning remains
outside the CI/CD pipeline scope and is maintained separately.

| ID | Owner | Task | Needs | Status and evidence |
|---|---|---|---|---|
| T05 | Lead | Check Free plan service limits; run throwaway Fargate task and CloudFront distribution | T04 | **Waiting on Lead's AWS test** — the Free-plan review and temporary Fargate deploy/test/destroy are documented; Lead will run the disposable CloudFront test later. |
| T06 | AppSec | Write requirements and data flow diagram | T01 | **Done** — [requirements and data flow](../../docs/phase1-requirements-and-data-flow.md) added with functional/security requirements and trust boundaries. |
| T07 | Compliance | Start control matrix and risk register | T01 | **Done** — [control-matrix workbook](../../docs/compliance-control-matrix.xlsx) and risk-register v0 exist; the v1 approval is tracked separately in T27. |
| T08 | API | Build local API skeleton and OpenAPI file | T01 | **Done** — API Lambda package and [openapi.yaml](../../api/openapi.yaml) exist. |
| T09 | Container | Build local records service skeleton and Dockerfile | T01 | **Done** — records-service app and Dockerfile exist. |
| T10 | DevSecOps | Design pipeline on paper (stages, checks, gates) | T01 | **Done** — current stages, checks, approval gates, and workflow relationships are documented below. |
| T11 | Lead | Record private-subnet network layout across two AZs, VPC endpoints, no NAT | T05 | **Done** — recorded in [decisions-network.md](../../infra/docs/decisions-network.md). |
| T12 | Lead | Infrastructure-as-code baseline: state storage, KMS, CloudTrail, tags, network | T03, T04, T11 | **Out of CI/CD Pipeline Scope (Decoupled Infrastructure Feature Work)** — maintained separately in `infra/`. |
| T13 | Lead + DevSecOps | GitHub OIDC trust, deploy role, first CI run | T03, T10, T12 | **Done** — recorded runs successfully assumed the configured GitHub OIDC roles and the security CI completed successfully. |
| T14 | Lead | Deploy skeleton end to end | T08, T12, T13 | **Done** — the API/OpenAPI documentation reflects the deployed dev API and a frontend deployment succeeded; current Lambda code-update verification is tracked below as an operational follow-up. |
| T15 | All | README run instructions and one merged pull request per person | T03, T09, T14 | **Deferred by Lead** — run instructions exist; the team PR evidence is intentionally skipped for now and this task is not marked complete. |
| T16 | Lead | Set up task board and weekly rhythm | T01 | **Deferred by Lead** — GitHub Projects board is skipped for now; [weekly cadence](../../docs/phase1-weekly-rhythm.md) is documented. |
| T17 | Lead | Gate 0 passed | T02, T06, T07, T15, T16 | **Not passed; sign-off deferred** — Lead requested skipping the human-evidence items for now. |
| T18 | DevSecOps | Gitleaks secrets scan in CI | T13 | **Done** — configured and passed in the latest recorded security scan. |
| T19 | DevSecOps | Semgrep or CodeQL SAST in CI | T13 | **Done** — Semgrep is configured and passed in the latest recorded security scan. |
| T20 | DevSecOps | Trivy dependency and Checkov infrastructure scans in CI | T13 | **Done** — Trivy blocks fixable HIGH/CRITICAL findings; Checkov scans Terraform in report-only mode (`--soft-fail`) by design. Both completed in recorded scan runs. |
| T21 | Lead + AppSec | Review/tune checks to block real problems without noise | T18, T19, T20 | **Done** — scan thresholds and the first ZAP report findings were reviewed; owner sign-off is tracked separately. |
| T22 | API + Container | Prepare infrastructure-as-code modules | T12 | **Out of CI/CD Pipeline Scope (Decoupled Infrastructure Feature Work)** — maintained separately in `infra/`. |
| T23 | Lead | ECR repositories with scan-on-push | T12 | **Out of CI/CD Pipeline Scope (Decoupled Infrastructure Feature Work)** — maintained separately in `infra/`. |
| T24 | DevSecOps | Build stage: build and scan images | T13, T23 | **Done** — scanner rebuild and image-gate workflows build and scan images; recorded runs passed. |
| T25 | DevSecOps | Sign images with Cosign | T24 | **Done** — the scanner rebuild workflow signs the pushed image; a scheduled run passed. |
| T26 | DevSecOps | Deploy stage with approval | T12, T13 | **Blocked on repository admin setup** — all AWS-write jobs now wait for a `production` environment approval; the environment reviewer and `PRODUCTION_APPROVAL_CONFIGURED=true` must be configured by a repository admin before deploy jobs can proceed. |
| T27 | Compliance | Control matrix v1 and risk register v1 | T06, T07 | **Drafts prepared; Compliance sign-off deferred** — [control-matrix v1 draft](../../docs/phase1-control-matrix-v1.md) and [risk-register v1 draft](../../docs/risk-register-v1.md) are ready for review; they are not approved or treated as complete. |
| T28 | AppSec | OWASP ZAP baseline scan in pipeline | T14, T26 | **Done** — GitHub Actions run 46321843499 completed the baseline and uploaded `zap-baseline-report` for seven days; the report records warnings and limited 403 coverage, detailed below. |
| T29 | AppSec | Threat model and secure coding checklist | T06 | **Done (deliverables prepared)** — [threat model and secure-coding checklist](../../docs/threat-model-and-secure-coding-checklist.md) added. |
| T30 | DevSecOps | Secrets handling plan (Secrets Manager, no keys in code) | T18 | **Done** — [secret-rotation.md](../../docs/secret-rotation.md) documents secret handling; GitHub AWS access uses OIDC rather than long-lived AWS keys. |
| T31 | DevSecOps | Deploy any tag to a separate weak-v1 demo stack | T26 | **Out of CI/CD Pipeline Scope (Decoupled Infrastructure Feature Work)** — any demo stack is maintained separately from deployment workflows. |
| T32 | DevSecOps | Planted-secret demo showing the pipeline catches it | T18, T20, T24 | **Done** — [demo workflow](./planted-secret-demo.yml) passed in GitHub run 46321843519; the synthetic key was generated only in runner temp storage and redacted. |
| T33 | DevSecOps | Pipeline architecture document | T24, T25, T26, T28 | **Done** — this README documents the scan, approval, deploy, image-gate, and ZAP architecture. |
| T34 | Lead | Gate 1 passed | T21, T22, T25, T27–T33 | **Not passed; sign-off deferred** — human sign-offs remain outstanding; T12, T22, T23, and T31 are separate infrastructure work, not CI/CD deliverables. |

## T21 review decision

- **Gitleaks:** keep findings blocking; no secret-finding exception was added.
- **Semgrep:** keep ERROR-severity findings blocking; lower-severity findings remain visible
  for tuning without blocking this phase.
- **Trivy:** keep fixable HIGH/CRITICAL findings blocking; unfixed findings remain reported
  for triage instead of creating an un-actionable gate.
- **Checkov:** keep findings report-only (`--soft-fail`). Terraform provisioning is
  independent infrastructure work, so IaC findings do not gate application build or
  deployment workflows; scanner execution errors still fail the job.
- **OWASP ZAP:** keep baseline findings report-only for initial rollout (`-I`); execution
  errors fail the scan job and the report is retained for seven days.

The first ZAP report (run 46321843499) had **0 FAIL, 2 WARN, 66 PASS**. Warnings included
missing Strict-Transport-Security and non-storable-content alerts; the root, `robots.txt`,
and `sitemap.xml` returned 403, limiting spider coverage. Keep the report-only baseline,
triage these warnings, and provide a safe 200-response API health/documentation path for
better coverage before treating this as a comprehensive DAST result. No threshold was
weakened to make a run pass.

## Completed and verified

- **Security scan:** the latest run on `main` passed on 2026-11-29
  ([run 46315236885](https://github.com/mahmoudtamerali/PayLogistics/actions/runs/46315236885)).
  Gitleaks, Semgrep, and Trivy completed successfully; Checkov is report-only.
  This run predates the OWASP ZAP step added below.
- **PR security scan and canary:** the first PR run passed Gitleaks, Semgrep, Trivy,
  Checkov, and the ZAP baseline in
  [run 46321843499](https://github.com/mahmoudtamerali/PayLogistics/actions/runs/46321843499).
  The `zap-baseline-report` artifact was uploaded and is retained for seven days. The
  earlier run exposed and led to a fix for report-directory permissions.
- **Planted-secret demo:** the GitHub-hosted Gitleaks canary passed in
  [run 46321843519](https://github.com/mahmoudtamerali/PayLogistics/actions/runs/46321843519).
- **Frontend deployment:** run 46304335258 passed on 2026-11-29
  ([run details](https://github.com/mahmoudtamerali/PayLogistics/actions/runs/46304335258)).
  OIDC authentication, S3 sync, and CloudFront invalidation all completed.
- **Scanner image rebuild:** the scheduled run on 2026-11-23 passed
  ([run 45209323746](https://github.com/mahmoudtamerali/PayLogistics/actions/runs/45209323746)).
  The workflow builds and scans the image, pushes it to ECR, and signs it with Cosign.
  That run predates the new source-scan prerequisite.
- **Image gate:** a pull-request run passed on 2026-11-26
  ([run 45840618259](https://github.com/mahmoudtamerali/PayLogistics/actions/runs/45840618259)).

## Unfinished or not yet verified

- **Lambda deployment:** the latest successful run I found
  ([run 46313434322](https://github.com/mahmoudtamerali/PayLogistics/actions/runs/46313434322))
  assumed the AWS role and built the deployment ZIP, but did not run the Lambda
  update step. The current workflow includes that step, but it has not yet been
  verified against AWS. Do not mark the Lambda code as deployed until a run shows
  the update step succeeding.
- **Lambda target review:** the current workflow lists ten function names below.
  Confirm the intended targets before running a deployment.
- **ZAP coverage:** the baseline ran and its report is uploaded; the API root and
  sitemap returned 403, so AppSec should provide a safe public health/docs path before
  claiming comprehensive endpoint coverage.
- **Production approval configuration:** the workflow jobs fail closed until a repository
  admin creates the `production` environment with `Amr-Khaled-Ahmed` as a required
  reviewer and sets the repository variable `PRODUCTION_APPROVAL_CONFIGURED=true`.
- **Scanner rebuild security gate:** the rebuild now waits for the reusable
  security scan; verify this ordering in the next scheduled or manually started run.
- **Image gate on the latest code:** the recorded pass was for a pull request, not
  the current `main` revision.
- **Local records-service and scanner tests:** collection was blocked because the
  local Python environment does not have the `moto` test dependency installed.

## Pipeline architecture

### Pipeline sequence

```mermaid
flowchart LR
  CODE["Main push / manual deploy"] --> SCAN["Reusable security scan"]
  SCAN --> APPROVE["Production environment approval"]
  APPROVE --> FE["Frontend deploy: S3 sync + CloudFront invalidation"]
  APPROVE --> LAMBDA["Lambda package + update"]
  SCHEDULE["Weekly scanner rebuild / manual run"] --> SCAN
  APPROVE --> BUILD["Build scanner image + image gate"]
  BUILD --> ECR["Push to ECR + Cosign sign"]
  PR["Pull request"] --> SCAN
  PR --> IMG["Image gate: records + scanner (no AWS writes)"]
```

The security scan includes Gitleaks, Semgrep, Trivy, OWASP ZAP, and report-only Checkov.
Terraform provisioning, formatting, validation, plans, and applies are not part of this
pipeline. Every
AWS-write job waits for that scan and then a separate GitHub `production` environment
approval job. AWS OIDC credentials are not exposed to the approval job. The deploy
job also fails closed until an admin sets the approval configuration variable described
below.
ZAP runs as a Docker container in the GitHub Actions job and reads its target from
the repository variable `ZAP_TARGET_URL`; its HTML report is written to an isolated
runner temp directory and uploaded for seven days. The baseline reports findings
without blocking the workflow; scan/tool/report errors fail the security job.
No ZAP process runs on the developer's computer.

## Workflows and resources

| Workflow | Purpose | GitHub variables / AWS resources |
|---|---|---|
| `security-scan.yml` | Gitleaks, Semgrep, Trivy, passive OWASP ZAP against the deployed API, and report-only Checkov (`--soft-fail`); reusable by deploy workflows | Built-in `GITHUB_TOKEN`; repository variable `ZAP_TARGET_URL`; ZAP report artifact (7 days); no AWS credentials |
| `planted-secret-demo.yml` | Manually demonstrate Gitleaks detection using an ephemeral synthetic key | GitHub-hosted runner only; no AWS credentials; canary value is not uploaded |
| `deploy-frontend.yml` | Sync `frontend/` to S3, then invalidate CloudFront | `AWS_FRONTEND_ROLE_ARN`; bucket `paylogistics-web-project-2026`; distribution `EU8I1IJY0Z7V8`; region `eu-west-1` |
| `deploy-lambdas.yml` | Package `api/lambdas/` and update configured Lambda functions | `AWS_LAMBDA_DEPLOY_ROLE_ARN`; region `eu-west-1`; function names listed below |
| `scanner-weekly-rebuild.yml` | Rebuild, scan, push, and sign the scanner image | `AWS_BACKEND_ROLE_ARN`; ECR repository `securecare-scanner`; region `eu-west-1` |
| `image-gate.yml` | Build and scan records-service and scanner images on pull requests | Local CI images `securecare-records:ci` and `securecare-scanner:ci`; no AWS credentials |

### GitHub repository variables used

The following variables are configured for the repository:

| Variable | Configured value / use |
|---|---|
| `AWS_BACKEND_ROLE_ARN` | `arn:aws:iam::199329817097:role/SecureCare-Backend-Infra-Role`; scanner image rebuild |
| `AWS_FRONTEND_ROLE_ARN` | `arn:aws:iam::199329817097:role/SecureCare-Frontend-Deploy-Policy`; frontend deployment |
| `AWS_LAMBDA_DEPLOY_ROLE_ARN` | `arn:aws:iam::199329817097:role/SecureCare-Lambda-Deploy-And-Update-Role`; Lambda deployment |
| `AWS_REGION` | `eu-west-1`; workflows currently set this region in their YAML |
| `CLOUDFRONT_DISTRIBUTION_ID` | `EU8I1IJY0Z7V8`; frontend cache invalidation |
| `ZAP_TARGET_URL` | Deployed API URL; required for push/manual/deployment scans and kept out of the workflow file |
| `PRODUCTION_APPROVAL_CONFIGURED` | Not configured yet; set to `true` only after a repository admin configures the `production` environment with the required reviewer |

`ZAP_TARGET_URL` is a GitHub Actions variable, which is plain text in repository
settings and is not a secret. It is suitable for the public API URL; do not put
credentials, tokens, or other sensitive values in it.

AWS authentication uses GitHub OIDC; no long-lived AWS access keys are listed as
workflow requirements.

The `production` environment is not yet configured: the current GitHub CLI identity
does not have repository-admin permission. Ask a repository admin to create the
`production` environment, add `Amr-Khaled-Ahmed` as a required reviewer, and set
`PRODUCTION_APPROVAL_CONFIGURED=true` only after the rule is active. Do not enable
self-review prevention unless a second reviewer is added.

### Lambda function names currently listed

`deploy-lambdas.yml` currently targets:

- `securecare-appointments`
- `securecare-assignments`
- `securecare-audit`
- `securecare-cognito-sync`
- `securecare-erase`
- `securecare-export`
- `securecare-files`
- `securecare-patients`
- `securecare-visit-notes`
- `securecare-incident`

## Workflow files

- [deploy-frontend.yml](./deploy-frontend.yml)
- [deploy-lambdas.yml](./deploy-lambdas.yml)
- [image-gate.yml](./image-gate.yml)
- [planted-secret-demo.yml](./planted-secret-demo.yml)
- [scanner-weekly-rebuild.yml](./scanner-weekly-rebuild.yml)
- [security-scan.yml](./security-scan.yml)

The frontend, Lambda, and scanner-image AWS write workflows all wait for
`security-scan.yml` and the `production` approval job. ZAP uses its passive baseline
scan against the deployed API URL; non-PR scans fail if `ZAP_TARGET_URL` is missing.
Findings are report-only for the initial rollout. The report artifact is retained for
seven days.

## Out of CI/CD pipeline scope: independent Terraform feature work

The DevSecOps CI/CD pipeline scope is finalized and intentionally decoupled from
Terraform infrastructure provisioning. T12 (baseline), T22 (modules), T23 (ECR), and
T31 (tagged demo stack) remain independent infrastructure feature work maintained
separately under `infra/`; they are not prerequisites for or wired into the application
deployment pipelines. Checkov remains a report-only inventory scan in
[`security-scan.yml`](./security-scan.yml) and does not gate deployments.

T34 Gate 1 remains a separate project sign-off and is not implied by completion of the
DevSecOps pipeline deliverables. Required human approvals and evidence are tracked
above.
