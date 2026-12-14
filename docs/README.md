# SecureCare Health — Documentation Index

Organized documentation, architecture guides, compliance artifacts, verification reports, and visual walkthroughs for **SecureCare Health** (`https://outship.me`).

---

## Directory Layout

```text
docs/
├── README.md                                  # This index
├── SecureCare_Health_Final_Report.pdf         # Comprehensive project final report
├── SecureCare_Health_Final_Presentation.pptx  # Final project presentation deck (67 slides)
├── SecureCare_AWS_Console_Implementation_Guide_v5.md
├── Incident-Response-Playbook.pdf
├── compliance-control-matrix.xlsx
├── demo-runbook.md
├── phase1-control-matrix-v1.md
├── phase1-requirements-and-data-flow.md
├── phase1-weekly-rhythm.md
├── risk-register-v1.md
├── secret-rotation.md
├── tabletop-incident.md
├── threat-model-and-secure-coding-checklist.md
├── images/                                    # Architecture diagram, infographic & README visuals
├── reports/                                   # Team deliverable PDFs (DEPI Round 5)
├── edge-frontend-report/                      # Frontend, CloudFront & AWS WAF verification report + screenshots
├── pipeline-report/                           # DevSecOps CI/CD architecture & 37 workflow evidence screenshots
└── portal-screenshots/                        # Complete 28-screenshot live portal walkthrough (PII redacted)
```

---

## 1. Executive Reports & Visual Overviews

| Document / Asset | Focus |
| :--- | :--- |
| [`SecureCare_Health_Final_Report.pdf`](SecureCare_Health_Final_Report.pdf) | Full DEPI Round 5 final project report covering architecture, security controls, compliance & testing |
| [`SecureCare_Health_Final_Presentation.pptx`](SecureCare_Health_Final_Presentation.pptx) | Final DEPI Round 5 presentation slide deck (`67` slides) |
| [`reports/SecureCare-Project-Guide.pdf`](reports/SecureCare-Project-Guide.pdf) | Consolidated end-to-end project guide combining architecture, operations, and walkthroughs |
| [`images/securecare-architecture.png`](images/securecare-architecture.png) | End-to-end AWS layered security architecture diagram |
| [`images/securecare-infographic.png`](images/securecare-infographic.png) | One-page DEPI Round 5 executive project infographic |

---

## 2. Implementation & Infrastructure Guides

| Document | Focus |
| :--- | :--- |
| [`SecureCare_AWS_Console_Implementation_Guide_v5.md`](SecureCare_AWS_Console_Implementation_Guide_v5.md) | Authoritative AWS Console blueprint for DynamoDB schemas, IAM policies, Cognito & Lambdas |
| [`reports/AWS-Implementation-Documentation.pdf`](reports/AWS-Implementation-Documentation.pdf) | AWS backend, API Gateway, Cognito, KMS & IAM implementation documentation |
| [`reports/Container-and-Monitoring-Documentation.pdf`](reports/Container-and-Monitoring-Documentation.pdf) | Private VPC, ECS Fargate (`records-service` & ClamAV `scanner`), CloudWatch alarms & incident automation |
| [`reports/Importing-Existing-AWS-Resources-into-Terraform.pdf`](reports/Importing-Existing-AWS-Resources-into-Terraform.pdf) | Step-by-step guide behind [`infra/terraform-import/`](../infra/terraform-import/README.md) (`520` imported AWS resources) |

---

## 3. Verification Reports & Visual Evidence

| Report / Archive | Focus |
| :--- | :--- |
| [`edge-frontend-report/frontend-cloudfront-waf-report.md`](edge-frontend-report/frontend-cloudfront-waf-report.md) | Frontend hardening, private S3 OAC, CloudFront CSP/Brotli (`73.6%`), and AWS WAF live tests (`14` screenshots) |
| [`pipeline-report/DevSecOps-Pipeline-Report.md`](pipeline-report/DevSecOps-Pipeline-Report.md) | DevSecOps CI/CD OIDC architecture, Gitleaks/Semgrep/Trivy/Checkov/ZAP/Cosign gates (`37` screenshots) |
| [`portal-screenshots/README.md`](portal-screenshots/README.md) | Full `28`-screenshot visual archive of `https://outship.me` public pages, Cognito PKCE & Patient Portal |

---

## 4. Security Architecture, Threat Modeling & Compliance

| Document | Focus |
| :--- | :--- |
| [`phase1-requirements-and-data-flow.md`](phase1-requirements-and-data-flow.md) | Functional requirements, trust boundaries & end-to-end data flow |
| [`threat-model-and-secure-coding-checklist.md`](threat-model-and-secure-coding-checklist.md) | Application threat model & secure coding controls |
| [`reports/Compliance-Report.pdf`](reports/Compliance-Report.pdf) | Healthcare compliance assessment and regulatory alignment report |
| [`compliance-control-matrix.xlsx`](compliance-control-matrix.xlsx) | Detailed compliance control mapping workbook |
| [`phase1-control-matrix-v1.md`](phase1-control-matrix-v1.md) | Phase 1 control matrix draft |
| [`risk-register-v1.md`](risk-register-v1.md) | Project risk register draft |

---

## 5. Operations, Runbooks & Incident Response

| Document | Focus |
| :--- | :--- |
| [`Incident-Response-Playbook.pdf`](Incident-Response-Playbook.pdf) | Security incident response playbook |
| [`tabletop-incident.md`](tabletop-incident.md) | Malware quarantine tabletop exercise |
| [`secret-rotation.md`](secret-rotation.md) | Zero-downtime Secrets Manager internal token rotation runbook |
| [`demo-runbook.md`](demo-runbook.md) | Live 10-minute security & Gate 3 demonstration script |
| [`phase1-weekly-rhythm.md`](phase1-weekly-rhythm.md) | Team engineering & verification cadence |
