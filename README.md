<div align="center">

# 🏥 SecureCare Health

**Cloud-Native Healthcare Portal & End-to-End Security Architecture on AWS**

[![Live Portal](https://img.shields.io/badge/Live%20Portal-outship.me-1F6E52?style=for-the-badge)](https://outship.me)
[![DEPI Round 5](https://img.shields.io/badge/DEPI-Round%205%20%C2%B7%20Cloud%20Security-0F2E24?style=for-the-badge)](#team--credits)
[![AWS Region](https://img.shields.io/badge/AWS-eu--west--1%20%2B%20Global%20Edge-232F3E?style=for-the-badge&logo=amazonaws)](https://aws.amazon.com/)
[![Python 3.12](https://img.shields.io/badge/Backend-Python%203.12-3776AB?style=for-the-badge&logo=python&logoColor=white)](api/)
[![Terraform](https://img.shields.io/badge/IaC-Terraform-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)](infra/)
[![CI/CD](https://img.shields.io/badge/CI%2FCD-GitHub%20OIDC%20%2B%20Security%20Gates-2088FF?style=for-the-badge&logo=githubactions&logoColor=white)](.github/workflows/README.md)

*Digital Egypt Pioneers Initiative (DEPI) · Round 5 · AWS Cloud Security Track · December 2026*

</div>

---

![SecureCare Health End-to-End AWS Architecture](docs/images/securecare-architecture.png)

---

## Overview

**SecureCare Health** (`https://outship.me`) is a cloud-native healthcare portal connecting patients, doctors, clinic staff, and administrators over a layered AWS security architecture. Every tier—from browser execution and CDN edge defense down to serverless APIs, isolated container malware scanning, and KMS-encrypted clinical storage—is engineered around **defense-in-depth**, **least-privilege IAM**, and **fail-closed controls**.

> **Repository Naming Note:** A few early AWS resource names and this workspace folder retain the initial project name (`PayLogistics`, `paylogistics-web-project-2026`, `paylogistics-dist`), while the live portal, domain (`outship.me`), and codebase operate under the **SecureCare Health** brand.

---

## Live Portal & Security Walkthrough

| Public Storefront (`https://outship.me/`) | Trust Center (`security.html`) |
| :---: | :---: |
| ![SecureCare Health Landing Page](docs/images/portal-landing.png)<br><sub>Public clinic storefront served privately from S3 via CloudFront OAC, TLS 1.2+, and AWS WAFv2.</sub> | ![SecureCare Health Trust Center](docs/images/portal-trust-center.png)<br><sub>Public security overview covering PKCE + MFA, care-team RBAC, upload screening, and audit logging.</sub> |
| **Cognito PKCE Auth Gate (`portal.html`)** | **Patient Portal Overview (`#overview`)** |
| ![Portal Authentication Gate](docs/images/portal-auth-gate.png)<br><sub>Unauthenticated clinical portal gate redirecting into Amazon Cognito Hosted UI (Authorization Code + PKCE).</sub> | ![Patient Portal Overview](docs/images/portal-overview.png)<br><sub>Live patient dashboard displaying upcoming consultations alongside diagnostic scan verdicts (`Verified` vs `Blocked`).</sub> |
| **Fail-Closed Malware Quarantine (`#files`)** | **Patient Profile & Data Rights (`#privacy`)** |
| ![Lab Documents and ClamAV Quarantine](docs/images/portal-lab-quarantine.png)<br><sub>Clean uploads (`5.88 MB`) transition to `Verified` with presigned download; the EICAR test file (`68 B`) stays `Blocked`.</sub> | ![Profile and Data Rights](docs/images/portal-profile-privacy.png)<br><sub>Self-service profile rectification, machine-readable JSON record export, and `Request ID`-tracked data erasure.</sub> |

> See the complete **28-screenshot live portal walkthrough** in [`docs/portal-screenshots/`](docs/portal-screenshots/README.md) and the **one-page project infographic** in [`docs/images/securecare-infographic.png`](docs/images/securecare-infographic.png).

---

## Security Architecture by Layer

### 1. Edge Defense, Private Hosting & Browser Security (`frontend/`, CloudFront, AWS WAF)
- **Private S3 Static Hosting (OAC):** Website files in `paylogistics-web-project-2026` have **Block all public access** enabled and are readable exclusively by CloudFront (`EU8I1IJY0Z7V8`) via Origin Access Control—direct S3 object requests return `403 AccessDenied`.
- **Encrypted Delivery & Single-Domain Proxy (`https://outship.me`):** CloudFront (`paylogistics-dist`) enforces HTTP `301` redirects to HTTPS, rejects legacy TLS 1.1 handshakes (TLS 1.2+ only), applies Brotli edge compression on static assets (~71%–79% smaller transfers), and routes `/api/*` uncached to API Gateway.
- **Custom Content Security Policy (`SecureCare-CSP-HeadersPolicy`):** Overrides origin headers across both `/` and `/api/*` to enforce `Strict-Transport-Security` (`max-age=31536000`), `X-Content-Type-Options: nosniff`, `X-Frame-Options: SAMEORIGIN`, `Referrer-Policy`, and `Content-Security-Policy` (`default-src 'self'`, `frame-ancestors 'none'`, and `connect-src` restricted strictly to `'self'`, Amazon Cognito, and S3 presigned buckets).
- **AWS WAFv2 (`SecureCare-WAF`):** Inspects CloudFront traffic globally using `AWSManagedRulesCommonRuleSet`, `AWSManagedRulesSQLiRuleSet`, `AWSManagedRulesAPISecurityRuleSet`, and a per-IP `Rate_Limiting_Rule` (`500` requests per `5` minutes), streaming blocked events to CloudWatch Logs Insights (`aws-waf-logs-securecare`).
- **XSS-Safe Zero-Dependency Frontend ([`frontend/`](frontend/README.md)):** Six-page public clinic site (`index.html`, `about.html`, `privacy.html`, `security.html`, `contact.html`, `terms.html`) with live session awareness plus the role-adapted clinical SPA (`portal.html`) implementing all `17` API paths (`22` operations in [`frontend/js/api.js`](frontend/js/api.js)). Backend data renders strictly via safe DOM text methods (`document.createElement` / `textContent`), with zero `innerHTML`, `eval()`, or third-party CDN script dependencies.

### 2. Identity, RBAC & Serverless Backend (`api/`)
- **Cognito OAuth 2.0 + PKCE:** Users authenticate via Amazon Cognito Hosted UI (`eu-west-1_S51fCYW5c`) using Authorization Code flow with PKCE. Tokens reside strictly in tab-scoped `sessionStorage` (`IdToken` sent in `Authorization`), with a `15`-second monitor ([`frontend/js/portal.js`](frontend/js/portal.js)) that automatically refreshes sessions near expiry and signs out if refresh fails.
- **9 Python 3.12 Lambdas & API Gateway (`securecare-api`):** Regional REST API (`dev` stage, exported in [`api/openapi.yaml`](api/openapi.yaml)) protected by a Cognito JWT authorizer, routing `8` RBAC-enforced API handlers plus `securecare-cognito-sync` (Cognito Post Confirmation trigger):

| Role | Access Scope |
| :--- | :--- |
| **`patient`** | Own profile, appointments, visit summaries, lab uploads, data export & pending erasure requests |
| **`doctor`** | Assigned patients (`securecare-assignments`), clinical visit notes, appointments & verified files |
| **`staff`** | Scheduling and non-clinical patient coordination (blocked from clinical visit notes) |
| **`admin`** | Doctor-patient assignment governance, audit log search (`securecare-audit`) & system oversight |

- **Encrypted Clinical Data Vault & Patient Data Rights:** Seven DynamoDB tables (`securecare-patients`, `securecare-assignments`, `securecare-appointments`, `securecare-visit-notes`, `securecare-files`, `securecare-audit`, `securecare-data-requests`) encrypted with customer-managed AWS KMS (`alias/securecare-data`). Appointment booking enforces `30`-minute UTC slots (`:00` or `:30`) across `consultation`, `follow_up`, and `lab_visit` visit types, while patient self-service (`#privacy`) supports contact rectification, JSON record export (`securecare-export`), and `Request ID`-tracked erasure requests that persist as `PENDING_APPROVAL` and fail closed without an approved workflow.

### 3. Zero-Internet VPC, Malware Quarantine & Private Containers (`scanner/`, `records-service/`, `infra/`)
- **Presigned Direct Uploads (`securecare-uploads-199329817097`):** Patients upload files (PDF/PNG/JPEG, up to 10 MB) straight to S3 via short-lived SSE-KMS pre-signed `PUT` URLs with CORS restricted to `https://outship.me` (plus local dev ports).
- **Zero-Internet Private VPC (`securecare-vpc`, `10.20.0.0/16`):** Two private subnets across two AZs with **no Internet Gateway and no NAT Gateway** ([`infra/docs/decisions-network.md`](infra/docs/decisions-network.md)). Containers communicate over AWS Gateway Endpoints (`S3`, `DynamoDB`) and Interface Endpoints (`ECR`, `SQS`, `Logs`, `KMS`, `Secrets Manager`).
- **Fail-Closed ECS Fargate ClamAV Scanner ([`scanner/`](scanner/README.md)):**
  - Uploads start as `PENDING_SCAN` in DynamoDB (`Processing` in the portal UI) and **cannot be downloaded**.
  - S3 `ObjectCreated` events trigger SQS (`securecare-scan`, backed by a DLQ); `scanner/worker.py` streams objects directly into `clamd` memory with zero disk writes.
  - **Clean files** move to `securecare-clean-199329817097` → invokes `securecare-files` Lambda → marks status `CLEAN` (**Verified**, enabling short-lived presigned download).
  - **Infected or oversized files** (verified end-to-end with the EICAR test signature) move to `securecare-quarantine-199329817097` → invokes `securecare-files` Lambda → marks status `QUARANTINED` (**Blocked**, keeping download disabled) and triggers a CloudWatch alarm.
- **Private Records Service ([`records-service/`](records-service/README.md)):** Hardened FastAPI service (`port 8080`, non-root user, read-only root filesystem) behind an internal ALB, protected by Secrets Manager internal token rotation ([`docs/secret-rotation.md`](docs/secret-rotation.md)).

### 4. DevSecOps CI/CD, IaC & Incident Automation (`.github/workflows/`, `infra/`)
- **Keyless GitHub OIDC & Approval Gates ([`.github/workflows/README.md`](.github/workflows/README.md)):** Zero static AWS credentials in git; deployments assume scoped IAM roles via OIDC only after security scans and `production` environment reviewer approval succeed.
- **Automated Security Gates (`security-scan.yml`, `image-gate.yml`):** **Gitleaks** (secrets), **Semgrep** (SAST), **Trivy** (dependencies + fixable HIGH/CRITICAL container CVEs), **Checkov** (Terraform report-only), **OWASP ZAP** (baseline DAST), plus a planted-secret validation workflow (`planted-secret-demo.yml`).
- **Supply-Chain Hygiene (`scanner-weekly-rebuild.yml`):** Weekly offline ClamAV signature rebuild from scratch, Trivy image gate check, and **Cosign** image signing before pushing to ECR.
- **Monitoring, Alarms & Incident Automation:** `11` CloudWatch Alarms + WAF alarm (`modules/monitoring`, `modules/waf_alarm`) → EventBridge → `securecare-incident` Lambda (`modules/incident_automation`) → SNS operational alerts, alongside CloudTrail log archiving and backup/retention modules (`modules/backup_retention`).

---

## Repository Structure

```text
├── .github/workflows/       # OIDC CI/CD, Gitleaks/Semgrep/Trivy/ZAP scans, weekly ClamAV rebuild & Cosign
├── api/
│   ├── lambdas/             # 9 Python 3.12 Lambdas (handlers, services, models, RBAC & KMS S3 helpers)
│   └── openapi.yaml         # Exported API Gateway OpenAPI 3.0.1 specification
├── docs/                    # Organized documentation hub (see docs/README.md)
│   ├── edge-frontend-report/# Frontend, S3 OAC, CloudFront CSP & AWS WAF live test report + 14 screenshots
│   ├── images/              # Architecture banner, DEPI infographic & redacted README walkthrough visuals
│   ├── pipeline-report/     # DevSecOps pipeline report & 37 CI/CD workflow verification screenshots
│   ├── portal-screenshots/  # Complete 28-screenshot visual archive of outship.me (PII redacted)
│   ├── reports/             # Team deliverable PDFs (Project Guide, AWS Impl, Compliance, Containers, TF Import)
│   ├── SecureCare_Health_Final_Report.pdf
│   ├── SecureCare_Health_Final_Presentation.pptx
│   ├── SecureCare_AWS_Console_Implementation_Guide_v5.md
│   ├── phase1-requirements-and-data-flow.md
│   ├── threat-model-and-secure-coding-checklist.md
│   └── demo-runbook.md
├── frontend/                # Vanilla HTML/CSS/JS public website & Cognito PKCE multi-role portal
├── infra/                   # Terraform VPC, ECS cluster, ClamAV scanner, records service, alarms & scripts
│   ├── examples/phase1-plan-only/
│   ├── modules/
│   ├── scripts/             # Isolation probes, Trivy image gate, recovery timing & Gate 3 evidence runner
│   ├── terraform-import/    # Imported live AWS Terraform configuration & stage import blocks (520 resources)
│   └── tests/               # Infrastructure & incident automation unit tests (pytest)
├── records-service/         # Private FastAPI container service (ECS behind internal ALB)
└── scanner/                 # ECS Fargate ClamAV SQS worker, Dockerfile, EICAR generator & unit tests
```

---

## Local Development, Testing & Operations

### 1. Run Offline Unit Tests (No AWS Needed)
```bash
cd infra && python -m pytest tests -q
cd records-service && python -m pytest -q
cd scanner && python -m pytest -q
```

### 2. Run Frontend & Records Service Locally
```bash
# Frontend (registered Cognito localhost callback is http://localhost:8080/portal.html)
cd frontend && python -m http.server 8080

# Records service skeleton with local DynamoDB
cd records-service && docker compose up --build
```

### 3. Cost Control & Hourly AWS Resources (Terraform)
The base stack costs minimal credits, while ECS Fargate tasks, the internal ALB, and VPC interface endpoints bill by the hour and stay off (`deploy = false`) until a test/demo session:
```bash
cd infra/examples/phase1-plan-only
terraform apply -var deploy=true -var interface_endpoints=true    # Start scanner, records service & endpoints
cd ../.. && bash scripts/gate3_runner.sh                         # Run Gate 3 checks (saves to infra/evidence/)
cd examples/phase1-plan-only
terraform apply -var deploy=false -var interface_endpoints=false # Tear down hourly resources right after testing
```
> **Local files excluded from Git:** Keep backups of `terraform.tfstate`, `terraform.tfvars`, `gate3.env`, and `infra/evidence/` outside the machine.

### 4. Live Edge Security Checks
```bash
# Verify HTTP -> HTTPS 301 redirect and CloudFront CSP / security headers
curl -I http://outship.me/
curl -sI https://outship.me/

# Verify direct S3 website access is blocked (403 AccessDenied)
curl -i https://paylogistics-web-project-2026.s3.eu-west-1.amazonaws.com/index.html

# Verify AWS WAF blocks XSS probes at the edge (403 Request blocked)
curl -i "https://outship.me/?q=%3Cscript%3Ealert(1)%3C/script%3E"
```

---

## Documentation Index

Browse the full documentation hub in [`docs/README.md`](docs/README.md), or jump straight to key deliverables:

| Document | Focus |
| :--- | :--- |
| [`docs/SecureCare_Health_Final_Report.pdf`](docs/SecureCare_Health_Final_Report.pdf) | Comprehensive final project report covering architecture, security controls, compliance & testing |
| [`docs/SecureCare_Health_Final_Presentation.pptx`](docs/SecureCare_Health_Final_Presentation.pptx) | Final DEPI Round 5 presentation slide deck (`67` slides) |
| [`docs/reports/SecureCare-Project-Guide.pdf`](docs/reports/SecureCare-Project-Guide.pdf) | Consolidated project guide combining architecture, operations & walkthroughs |
| [`docs/edge-frontend-report/frontend-cloudfront-waf-report.md`](docs/edge-frontend-report/frontend-cloudfront-waf-report.md) | Frontend, private S3 OAC, CloudFront CSP/Brotli & AWS WAF live attack test report (`14` screenshots) |
| [`docs/pipeline-report/DevSecOps-Pipeline-Report.md`](docs/pipeline-report/DevSecOps-Pipeline-Report.md) | DevSecOps CI/CD architecture, security gates, OIDC workflows & live test evidence (`37` screenshots) |
| [`docs/portal-screenshots/README.md`](docs/portal-screenshots/README.md) | Complete `28`-screenshot visual walkthrough of `https://outship.me` & Patient Portal |
| [`docs/reports/AWS-Implementation-Documentation.pdf`](docs/reports/AWS-Implementation-Documentation.pdf) | Backend API, Cognito, KMS & IAM implementation documentation ([Console Guide v5](docs/SecureCare_AWS_Console_Implementation_Guide_v5.md)) |
| [`docs/reports/Container-and-Monitoring-Documentation.pdf`](docs/reports/Container-and-Monitoring-Documentation.pdf) | Private VPC, ECS Fargate containers, CloudWatch alarms & incident automation documentation |
| [`docs/reports/Importing-Existing-AWS-Resources-into-Terraform.pdf`](docs/reports/Importing-Existing-AWS-Resources-into-Terraform.pdf) | Account-wide AWS-to-Terraform import guide ([`infra/terraform-import/`](infra/terraform-import/README.md)) |
| [`docs/phase1-requirements-and-data-flow.md`](docs/phase1-requirements-and-data-flow.md) | Functional requirements, trust boundaries & end-to-end data flow |
| [`docs/threat-model-and-secure-coding-checklist.md`](docs/threat-model-and-secure-coding-checklist.md) | Application threat model & secure coding controls |
| [`docs/reports/Compliance-Report.pdf`](docs/reports/Compliance-Report.pdf) | Healthcare compliance report ([Excel matrix](docs/compliance-control-matrix.xlsx) · [control draft](docs/phase1-control-matrix-v1.md) · [risk register](docs/risk-register-v1.md)) |
| [`docs/Incident-Response-Playbook.pdf`](docs/Incident-Response-Playbook.pdf) | Incident response procedures ([malware tabletop exercise](docs/tabletop-incident.md)) |
| [`docs/demo-runbook.md`](docs/demo-runbook.md) | Live 10-minute security & Gate 3 demonstration script |
| [`docs/secret-rotation.md`](docs/secret-rotation.md) | Zero-downtime internal token rotation runbook |
| [`frontend/README.md`](frontend/README.md) · [`api/README.md`](api/README.md) · [`infra/README.md`](infra/README.md) | Component-specific setup, IAM notes & operational checklists |
| [`.github/workflows/README.md`](.github/workflows/README.md) | DevSecOps CI/CD architecture, OIDC setup & ZAP/SAST/image-gate tuning |

---

## Team & Credits

Built by **DEPI Round 5 — AWS Cloud Security Track** (December 2026), supervised by **Eng. Samah Eisa**:

- **Mahmoud Tamer** — Frontend Web App, Cognito PKCE Integration, Private S3 Website (OAC), CloudFront & CSP Headers, AWS WAF & CloudWatch Logs
- **Amr Eldhshan** · **Abdulrahman Ashraf** · **Mohamed Abdelgawad** · **Saif Aboalnagaa** · **Yousef Abdlghfar** — Backend APIs, Cognito & RBAC, Terraform VPC & ECS Infrastructure, ClamAV Scanner Pipeline, DevSecOps CI/CD, Compliance & Monitoring
