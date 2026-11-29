# Phase 1 control matrix v1 — working draft

**Status:** Prepared for Compliance review on 2026-11-30. This is a technical
evidence map, not legal advice or a compliance attestation. Requirement wording is
carried forward from [compliance-control-matrix.xlsx](./compliance-control-matrix.xlsx);
Compliance must validate applicability, interpretation, status, and proof before
accepting this version.

| ID | Control area from the workbook | Current evidence/status | Remaining action / owner |
|---|---|---|---|
| C01 | Breach reporting | Incident Response Playbook exists and describes reporting deadlines. | Compliance to validate scope, contacts, and notification procedure. |
| C02 | Explicit consent | Planned in the workbook; no verified consent capture/evidence was found. | Product/API + Compliance to implement and approve. |
| C03 | Data minimization | Planned request-schema checks are listed; runtime enforcement is not verified. | API to enforce and test allowed fields. |
| C04 | Access, correction, export, erasure, consent withdrawal | Export/erasure request tracking exists; destructive erasure is fail-closed and correction/withdrawal are not verified. | Compliance/API to approve procedures and implement missing flows. |
| C05 | Security safeguards | TLS, encryption, roles, and network protections are documented; deployed configuration evidence is incomplete. | Lead/AppSec to attach deployment evidence and close gaps. |
| C06 | Retention | Workbook values are explicitly assumptions; no approved schedule is recorded. | Compliance to approve periods and deletion mechanisms. |
| C07 | Cross-border processing | AWS region is set to `eu-west-1`; no approved residency/transfer assessment is recorded. | Compliance/Lead to approve region and transfer basis before real data. |
| C08 | Sensitive health data consent/protection | Separate health-data consent is planned; implementation is not verified. | Compliance/Product to approve and API to implement. |
| C09 | Unique IDs and access control | Cognito and role/object authorization are implemented in the API design. | AppSec to verify admin MFA and retain cross-role test evidence. |
| C10 | Activity logging/review | CloudTrail, CloudWatch, and audit events are documented. | Lead/Compliance to verify retention, review ownership, and deployed settings. |
| C11 | Transport security | CloudFront, API Gateway, and load-balancer TLS are documented. | DevSecOps to attach endpoint/configuration evidence. |
| C12 | Backup and disaster recovery | Backup plan and one recovery test are documented; repeated restore evidence and approved RPO/RTO are missing. | Container/Lead to repeat test and Compliance to approve targets. |
| C13 | Integrity and protection from change/destruction | Image signing and storage controls are documented; deployed versioning/permissions need evidence. | DevSecOps to verify deployed settings and signature verification. |
| C14 | Incident response | Incident Response Playbook exists. | Compliance/Lead to approve roles, contact path, and exercise evidence. |
| C15 | Business associate/vendor agreements | No approved AWS BAA evidence was found. | Lead/Compliance to confirm agreements and service eligibility. |
| C16 | Affected-person notification | Incident Response Playbook records notification timing. | Compliance to validate applicability, criteria, and approved wording. |
| C17 | Privacy by design/default | Threat model/checklist and private-network design are documented; network baseline remains parked for Yusef. | AppSec to review; Yusef to finish the IaC-dependent network evidence. |
| C18 | Processing inventory | A complete inventory of data, purpose, location, and access was not found. | Compliance/API to prepare and approve the inventory. |
| C19 | Incident register | No operational breach/incident register with owners and evidence was found. | Compliance to establish the register and retention/access controls. |

## Approval state

The control matrix is not approved while C02–C08 and C15–C19 have open implementation,
policy, or evidence work. The risk register is in
[risk-register-v1.md](./risk-register-v1.md). Compliance must review both documents
and record acceptance before T27 is marked complete.
