# SecureCare threat model and secure-coding checklist

Status: T29 deliverable prepared on 2026-11-30. This is a design review aid, not a
penetration-test report or legal/compliance certification. Revisit it when the
architecture, threat surface, or data classification changes.

## Scope and assumptions

The system handles sensitive health information. Development and demonstrations use
synthetic data. Trust boundaries and flows are described in
[phase1-requirements-and-data-flow.md](./phase1-requirements-and-data-flow.md).
The public API is protected by Cognito; individual Lambda handlers must still enforce
role and object-level authorization.

## STRIDE review

| Category | Threat scenario | Existing design controls | Follow-up / residual concern |
|---|---|---|---|
| Spoofing | A stolen or forged identity token is used to impersonate a patient or clinician. | Cognito authorizer validates identity tokens; role context is derived from verified claims. | Confirm MFA policy and test token expiry/revocation behavior for each user class. |
| Tampering | A caller changes a patient, appointment, file, or note identifier to access another person's data. | Handlers perform role/object checks; doctors are checked against assignments; request inputs are validated. | Keep negative cross-patient and cross-role tests in CI and preserve their reports. |
| Repudiation | A user denies viewing or changing a record, or an operator alters audit evidence. | Audit events and CloudTrail/CloudWatch logging are part of the design. | Confirm retention, access separation, and tamper-resistance; one-account administration remains a risk. |
| Information disclosure | PHI is exposed by public storage, overly broad access, logs, URLs, or browser storage. | Private S3 access, scoped IAM, short-lived file URLs, role checks, and token handling are documented. | Review every log and response for PHI; verify deployed bucket policies, headers, and CORS. |
| Denial of service | Large uploads, expensive queries, or request floods exhaust API/container capacity. | Request/file limits, queues, WAF/rate controls, and alarms are documented. | Exercise rate limits and recovery repeatedly; current recovery evidence is limited. |
| Elevation of privilege | A staff user reaches clinical notes, or a low-privilege service gains broad AWS access. | Role-specific authorization and least-privilege service roles are the design baseline. | Re-review IAM policies and role tests whenever handlers or resources change. |
| Supply chain | A vulnerable or substituted dependency/image reaches a deployment. | Gitleaks, Semgrep, Trivy, image gating, Cosign signing, and OIDC deployment are configured. | Verify signature verification before production use and retain current scan evidence. |
| Malicious file | An uploaded file bypasses scanning or scanner failure is treated as clean. | S3/SQS scanner flow separates clean and quarantine; missing verdicts must fail closed. | Re-test clean, infected, oversized, malformed, and scanner-unavailable cases. |

## Secure-coding checklist

Use this checklist for API, frontend, and container changes:

1. Authenticate at the API boundary and validate the token issuer, audience, expiry,
   and expected claims.
2. Derive the caller identity from the verified token; never trust a caller-supplied
   patient or clinician identity.
3. Enforce role checks and object ownership/assignment checks in server-side code.
4. Deny by default; explicitly reject unsupported routes, roles, fields, and methods.
5. Validate path, query, and body values against allowlists and size limits.
6. Use conditional writes/transactions where concurrent updates could violate
   authorization or data integrity.
7. Return generic client errors; keep stack traces and internal identifiers out of
   responses.
8. Never log PHI, access tokens, secrets, file contents, or full request bodies.
9. Record sensitive reads/writes with a request ID and minimal non-PHI metadata.
10. Keep S3 buckets private; scope object keys, presigned URLs, and URL lifetimes to
    the authorized operation.
11. Treat every upload as untrusted; do not release it as clean without a successful
    scanner verdict.
12. Use TLS and explicit CORS origins; do not use wildcard origins with credentials.
13. Store runtime secrets in Secrets Manager and use OIDC for CI; never commit keys.
14. Scope IAM permissions to required actions and resource ARNs; avoid wildcard
    resource access where a resource can be named.
15. Encrypt sensitive data at rest and verify the intended key and retention policy.
16. Keep dependencies and base images current; run source and image scans before
    publishing.
17. Verify signed images before deploying them to production.
18. Make privacy export/erasure operations auditable; keep destructive erasure disabled
    until its approval and recovery process is implemented.
19. Test authorization failures, validation failures, scanner failures, and retry paths;
    do not treat an unavailable security check as a successful verdict.

## Review evidence

- CI scan configuration and thresholds: [security-scan workflow](../.github/workflows/security-scan.yml).
- Image build/gate configuration: [image-gate workflow](../.github/workflows/image-gate.yml)
  and [weekly scanner rebuild workflow](../.github/workflows/scanner-weekly-rebuild.yml).
- API behavior and role requirements: [API README](../api/README.md).
- Security scan results and follow-up status: [workflow status README](../.github/workflows/README.md).

Items in this checklist describe required controls; inclusion here does not by itself
prove that a control is deployed or independently tested.
