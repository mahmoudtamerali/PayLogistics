# SecureCare risk register v1

**Status:** Draft for Compliance/Lead review, 2026-11-30. Ratings are qualitative
initial estimates, not measured probabilities or accepted residual-risk decisions.
Do not treat this register as a compliance certification.

| ID | Risk | Likelihood | Impact | Existing controls/evidence | Required treatment / owner | Residual |
|---|---|---:|---:|---|---|---|
| R-01 | A patient or clinician accesses another person's records through an authorization or object-ID error. | Medium | Critical | Cognito authorizer, handler-level RBAC/ownership checks, assignment model, API tests. | API: maintain negative cross-role and cross-patient tests; AppSec: review changes. | Medium |
| R-02 | Health data is exposed through logs, error responses, URLs, or browser storage. | Medium | Critical | Generic error handling, request IDs, private storage and token-handling requirements. | AppSec: verify logs/responses contain no PHI and review browser storage and response headers. | Medium |
| R-03 | A malicious upload reaches users before it is scanned. | Medium | High | S3/SQS scanner pipeline separates clean and quarantine; Gate 3 evidence records an EICAR test. | Container/API: repeat infected, oversized, malformed, and scanner-failure tests. | Low–Medium |
| R-04 | A vulnerable or tampered dependency/image reaches a deployment. | Medium | High | Gitleaks, Semgrep, Trivy, image gate, Cosign signing, and OIDC workflows are configured. | DevSecOps: verify signatures before deploy and rerun gates after changes. | Medium |
| R-05 | A deployment proceeds with an unreviewed change or a failed/missing security check. | Medium | High | Frontend/Lambda deployments depend on security scan; scanner ECR rebuild now does too. | Lead/DevSecOps: configure required GitHub environment approval and verify it blocks an unapproved run. | Medium |
| R-06 | Service outage or delayed recovery causes loss of access to records or file processing. | Medium | High | Alarms, queue/DLQ, and one recorded recovery test exist. | Container/Compliance: repeat recovery tests and document target RTO/RPO. | Medium |
| R-07 | Retention, consent, or data-rights handling conflicts with policy or law. | Medium | Critical | Control matrix, privacy-request tracking, and retention documentation exist; destructive erasure fails closed. | Compliance/API: approve consent, retention, export, and dual-control erasure procedures. | Medium |
| R-08 | Audit evidence is altered or unavailable after an administrator compromise. | Low–Medium | High | CloudTrail/CloudWatch/audit-table design and incident procedures are documented. | Lead/Compliance: validate retention and tamper controls; address the single-account limitation. | Medium |
| R-09 | CI cannot publish a required security report or the DAST target is not configured. | Medium | Medium | ZAP is conditional on `ZAP_TARGET_URL`; report artifact retention is seven days. | DevSecOps: keep the repository variable configured and check artifacts after each scan. | Low |
| R-10 | The deployment target list or permissions include an unintended function/resource. | Medium | High | Workflow target lists are explicit and OIDC roles are scoped. | Lead/API: review target names and role trust/policy before production deployment. | Medium |

## Review record

- Initial register compiled from the checked-in project guide, API documentation,
  workflow configuration, Gate 3 results, and control matrix.
- Compliance and Lead acceptance, likelihood/impact calibration, and evidence links
  remain required before this draft is considered an approved register.
- Track each treatment to closure in the team's task board; update this file after
  significant architecture or risk changes.
