# Phase 1 requirements and data flow

Status: T06 deliverable. This describes the current design; it is not a compliance
certification. Use synthetic data in development, CI, and demonstrations.

## Functional requirements

1. Authenticate users through Cognito and identify their role as patient, doctor,
   staff, or admin.
2. Enforce authorization in the API: patients access only their own records, doctors
   access only assigned patients, staff do not access clinical notes, and admin access
   is limited to approved administrative functions.
3. Support patient, appointment, assignment, visit-note, file, audit, and privacy
   request workflows through the documented API.
4. Accept file uploads only through the controlled upload flow. Do not mark a file
   clean unless the scanner returns a clean verdict; failed or missing scans fail
   closed.
5. Record auditable events for sensitive reads and writes without logging patient
   data, tokens, or request bodies.
6. Track data export and erasure requests. Erasure remains pending approval; this
   design does not authorize an automatic destructive worker.

## Non-functional requirements

- Require TLS for public traffic and restrict browser origins to the approved frontend.
- Encrypt sensitive data at rest and use least-privilege service identities.
- Keep data services private; do not add a NAT route to the private service subnets.
- Use GitHub OIDC for CI access to AWS; do not store long-lived AWS access keys in
  the repository.
- Scan source, dependencies, and container images before publishing or deploying.
- Bound uploaded file sizes, request sizes, pagination, and presigned URL lifetimes.
- Retain audit and operational evidence according to the approved retention schedule.
- Review consent, retention, regional residency, and legal requirements with Compliance
  before using real patient data.

## Data flow

```mermaid
flowchart LR
  User["Patient / doctor / staff / admin"] --> Browser["Browser"]
  Browser --> CF["CloudFront"]
  CF --> Frontend["Private S3 frontend bucket"]
  Browser --> APIGW["API Gateway"]
  APIGW --> Cognito["Cognito authorizer"]
  Cognito --> Lambdas["API Lambda handlers"]
  Lambdas --> DB["DynamoDB records and audit tables"]
  Lambdas --> Files["S3 file buckets"]
  Files --> Queue["SQS scan queue"]
  Queue --> Scanner["ECS Fargate ClamAV scanner"]
  Scanner --> Clean["S3 clean bucket"]
  Scanner --> Quarantine["S3 quarantine bucket"]
  Clean --> Verdict["Files Lambda verdict bridge"]
  Quarantine --> Verdict
  Lambdas --> Records["Internal records service via private load balancer"]
  Records --> DB
  CI["GitHub Actions"] --> OIDC["GitHub OIDC"]
  OIDC --> AWS["Scoped AWS deploy roles"]
  AWS --> Frontend
  AWS --> CF
  AWS --> Lambdas
  AWS --> ECR["ECR image repositories"]
```

## Trust boundaries

- **Internet to browser/CloudFront:** public requests are terminated at CloudFront;
  static content is read from the private frontend bucket.
- **Browser to API Gateway:** API requests require the Cognito authorizer; handler
  code performs role and object-level checks.
- **API to private services/data:** Lambdas use scoped roles to reach data stores and
  private services; request parameters alone never grant access.
- **File-ingest boundary:** uploaded files remain untrusted until the scanner verdict
  is recorded; quarantine is separate from the clean bucket.
- **CI to AWS:** GitHub Actions assumes scoped roles through OIDC only after the
  reusable security scan succeeds.

## Evidence and open items

- API paths and integrations: [OpenAPI specification](../api/openapi.yaml).
- API handlers and required IAM/environment notes: [API README](../api/README.md).
- Private network design: [network decision](../infra/docs/decisions-network.md).
- Container and scanner design: [infrastructure README](../infra/README.md).
- Free-plan and architecture background: [project guide](./SecureCare%20Project%20Guide%20everything%20in%20one%20place%20%282%29.pdf).
- Consent, retention, and Compliance approval remain explicit review items; this
  document does not claim that every requirement is implemented.
