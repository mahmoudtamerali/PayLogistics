# SecureCare — AWS Console Implementation Guide (v5 — Authoritative Engineering Blueprint)

**Version:** 5.0  
**Purpose:** Complete, self-contained engineering blueprint reconciled against the SecureCare Python backend, Swagger 2.0 API contract, and owner-reported AWS deployment state. This v5 document is the operational source of truth for Lambda creation, API Gateway wiring, least-privilege permissions, and verification.  


## Deployment profile — values supplied for this AWS account

The owner reports that `securecare-api` is already imported and deployed and that the nine Lambdas are next to be created and wired. API ID, stage, invoke URL, live integration state, and DNS/custom-domain state were not independently queried; keep unknown values as explicit placeholders.

| Variable | Confirmed value | Status |
|---|---|---|
| `AWS_ACCOUNT_ID` | `199329817097` | Confirmed |
| `AWS_REGION` | `eu-west-1` | Confirmed |
| `KMS_KEY_ARN` | `arn:aws:kms:eu-west-1:199329817097:key/a5a38cac-f23c-4cbc-8524-8b5de906cb82` | Confirmed ARN; key policy not reviewed |
| `USER_POOL_ID` | `eu-west-1_S51fCYW5c` | Derived from supplied ARN |
| `USER_POOL_ARN` | `arn:aws:cognito-idp:eu-west-1:199329817097:userpool/eu-west-1_S51fCYW5c` | Confirmed |
| `APP_CLIENT_ID` | `265sf66rn74fpel2s798v26nd4` | Confirmed; client type/settings not provided |
| `COGNITO_DOMAIN` | `https://eu-west-1s51fcyw5c.auth.eu-west-1.amazoncognito.com` | Confirmed |
| `UPLOADS_BUCKET` | `securecare-uploads-199329817097` | Confirmed name and ARN |
| `CLEAN_BUCKET` | `securecare-clean-199329817097` | Confirmed name and ARN |
| `AUDIT_TTL_STATUS` | `DISABLED` | Confirmed |
| `FRONTEND_ORIGIN` | Production cross-origin frontend: `https://outship.me`; optional `https://app.outship.me`; local: `http://localhost:3000` | Domain supplied by owner; verify final topology and exact origin |
| `COGNITO_CALLBACK_URL` | Local: `http://localhost:3000/callback`; production: `https://outship.me/<confirmed-callback-path>` | Confirm frontend callback route before adding to Cognito |
| `COGNITO_SIGNOUT_URL` | Local: `http://localhost:3000`; production: `https://outship.me` (or actual app subdomain) | Confirm frontend and sign-out URL in Cognito App Client |
| API Gateway REST API | `securecare-api` (Regional, `eu-west-1`) | **Imported & Deployed** per owner; verify live state in Console |
| `API_ID` | `<API_ID>` | API reported imported/deployed; paste live API ID |
| `API_STAGE` | `<API_STAGE>` | API reported imported/deployed; paste live stage |
| `API_INVOKE_URL` | `<API_INVOKE_URL>` | Paste the deployed stage invoke URL |
| `CUSTOM_DOMAIN` | `outship.me` (`https://outship.me`) | Owner supplied; verify custom-domain/CloudFront mapping and TLS |
| `CURSOR_HMAC_SECRET_ARN` | `<CURSOR_HMAC_SECRET_ARN>` | Create the secret and paste its exact ARN into five paginated Lambdas |
| CloudWatch retention/log groups | Not provided | Pending |
| Existing IAM roles/policies | Not provided | Pending |
| API Gateway CloudWatch role | Not provided | Pending |
| KMS key policy | Not provided | Pending review |
| S3 versioning / Block Public Access | Not provided | Must verify in console |
| Malware scanning workflow | Not created | Pending; downloads must remain blocked until implemented |

**Important:** the App Client ID is not a secret. Do not send an App Client Secret, AWS access keys, session tokens, passwords, or patient data. The v4_2 file named in the request was not found; this v5 used the available complete v4 guide and the current repository sources.

### Concrete ARN patterns for this account

- DynamoDB table: `arn:aws:dynamodb:eu-west-1:199329817097:table/TABLE_NAME`
- DynamoDB index: `arn:aws:dynamodb:eu-west-1:199329817097:table/TABLE_NAME/index/INDEX_NAME`
- Lambda function: `arn:aws:lambda:eu-west-1:199329817097:function:FUNCTION_NAME`
- Lambda log group: `arn:aws:logs:eu-west-1:199329817097:log-group:/aws/lambda/FUNCTION_NAME:*`
- API Gateway execution ARN: `arn:aws:execute-api:eu-west-1:199329817097:API_ID/STAGE/METHOD/PATH` (API ID and stage remain pending)
- KMS key: `arn:aws:kms:eu-west-1:199329817097:key/a5a38cac-f23c-4cbc-8524-8b5de906cb82`


> **Important compatibility rule:** هذا الدليل مبني على الـ schema الذي أرسله مالك المشروع. أسماء الجداول والمفاتيح أدناه هي المرجع. لا تغيّر Primary Keys للجداول الموجودة. لا تنشئ جداول `securecare-care-list` أو `securecare-records`؛ الأسماء الصحيحة الآن هي `securecare-assignments` و`securecare-visit-notes`.

---

## 0. القرارات المعمارية النهائية

### 0.1 DynamoDB tables

| Table | Partition key (String) | Sort key (String) | GSIs |
|---|---|---|---|
| `securecare-patients` | `patient_id` | — | — |
| `securecare-assignments` | `clinician_id` | `patient_id` | `ByPatient`: `patient_id` / `clinician_id` |
| `securecare-appointments` | `appointment_id` | — | `ByPatient`: `patient_id` / `startsAt`; `ByDoctor`: `clinician_id` / `startsAt`; `ByDay`: `day` / `startsAt` |
| `securecare-visit-notes` | `patient_id` | `note_id` | — |
| `securecare-files` | `fileId` | — | `ByPatient`: `patient_id` / `createdAt` |
| `securecare-audit` | `patient_id` | `event_id` | `ByDay`: `day` / `event_id`; TTL `expiresAt` |
| `securecare-data-requests` | `patient_id` | `request_id` | Optional `ByStatus`: `status` / `requested_at` (ALL) |

**Existing keys to preserve exactly:**
- `securecare-assignments`: PK `clinician_id`, SK `patient_id`.
- `securecare-visit-notes`: PK `patient_id`, SK `note_id`.
- `securecare-audit`: PK `patient_id`, SK `event_id`.

The existing `securecare-appointments` table uses `appointment_id` as its PK in the schema supplied for this guide. Confirm that the actual table in the AWS console also says `appointment_id`. If it currently says `appointmentId`, do not attempt to change it: DynamoDB primary-key attributes cannot be renamed in place. In that case either keep the actual key name and change the application mapping, or create a migration plan before replacing the table.

### 0.2 Four application roles only

Cognito groups: `patient`, `doctor`, `staff`, `admin`. There is no `scanner` user/group. A future malware-scanning workload, if enabled, must use a non-human AWS service role and must not be represented as an application role.

### 0.3 AWS components

- Amazon Cognito User Pool: authentication, MFA, four groups.
- API Gateway **REST API / Regional**: public API entry, Cognito authorizer, request validation, throttling, access logs.
- Nine Lambda functions, each with its own execution role and inline least-privilege policy. Eight are API handlers; `securecare-cognito-sync` is a Cognito Post Confirmation trigger and is not an API Gateway integration.
- DynamoDB: seven tables above. Preserve every listed primary key and GSI exactly.
- S3: private upload and clean-file buckets; used by the files Lambda for pre-signed URLs. Uploads remain untrusted until a separately deployed trusted malware/content scanner marks them `CLEAN`.
- CloudWatch Logs: nine Lambda log groups plus one API access log group (10 total).
- Cognito self-registration is enabled for patient onboarding only. The Post Confirmation trigger assigns the `patient` group and creates a baseline patient row; privileged groups are admin-provisioned only.
- Optional but recommended: SQS/Step Functions for asynchronous erasure and large exports. The tracking table records workflow state; it is not itself approval or a worker.

### 0.4 Lambda function inventory

The repository deployment reference (`deployment/lambda_configuration.md`) defines these nine functions. Check for existing functions before creating duplicates. Eight are API handlers; `securecare-cognito-sync` is a Cognito Post Confirmation trigger, not an API Gateway integration.

| Function | Handler | Responsibility | Memory | Timeout |
|---|---|---|---:|---:|
| `securecare-patients` | `handlers.patients.handler` | Current patient's profile; controlled profile reads/updates | 256 MB | 10 s |
| `securecare-assignments` | `handlers.assignments.handler` | Doctor-patient assignment lookup and admin management | 256 MB | 10 s |
| `securecare-appointments` | `handlers.appointments.handler` | Appointment lifecycle and clinician directory | 256 MB | 15 s |
| `securecare-visit-notes` | `handlers.visit_notes.handler` | Clinical notes read/create | 256 MB | 15 s |
| `securecare-files` | `handlers.files.handler` | File metadata and pre-signed URLs | 256 MB | 15 s |
| `securecare-export` | `handlers.export_data.handler` | Patient export request and status | 512 MB | 60 s |
| `securecare-erase` | `handlers.erase_data.handler` | Pending erasure request/status; destructive workflow fails closed | 512 MB | 900 s |
| `securecare-audit` | `handlers.audit_log.handler` | Admin audit search and audit event support | 256 MB | 15 s |
| `securecare-cognito-sync` | `handlers.cognito_sync.handler` | Post Confirmation trigger; patient group/profile initialization | 256 MB | 10 s |

Runtime for all: **Python 3.12**, architecture **arm64**, outside a VPC initially. Use individual roles in section 5.4. The eight API handlers are wired to the already-imported `securecare-api`; attach the ninth function to the existing User Pool trigger separately. Package only `common/`, `handlers/`, `services/`, and `models/` at ZIP root. No Function URL or public Lambda URL.

## 1. Before you touch AWS

### 1.1 Choose and record one Region

1. Sign in with an IAM administrator/deployer identity protected by MFA. Do not use root for daily work.
2. Use the confirmed Region `eu-west-1` for all regional resources in this guide. Do not create duplicate resources in another Region.
3. Use these confirmed identifiers: Account `199329817097`; Region `eu-west-1`; KMS key `arn:aws:kms:eu-west-1:199329817097:key/a5a38cac-f23c-4cbc-8524-8b5de906cb82`; User Pool `eu-west-1_S51fCYW5c`; User Pool ARN `arn:aws:cognito-idp:eu-west-1:199329817097:userpool/eu-west-1_S51fCYW5c`; upload bucket `securecare-uploads-199329817097`; clean bucket `securecare-clean-199329817097`. Collect table ARNs from DynamoDB as part of the verification steps.
4. Do not create duplicate tables in another Region by mistake.

### 1.2 Prerequisites

Before Lambda/API creation, ensure the following exist:

- Seven DynamoDB tables and the required GSIs in `ACTIVE` state (the `ByStatus` GSI on `securecare-data-requests` is optional/recommended; verify whether it has been created).
- Customer-managed KMS key for DynamoDB/S3 encryption if this is part of the current account design.
- Cognito User Pool with the four groups.
- Two private S3 buckets (uploads and clean/quarantine workflow) if file upload/download is in scope.
- CloudWatch log groups (section 4).

### 1.3 Schema dictionary — exact attributes and constraints

DynamoDB only enforces key schema and item-level data types for key attributes. Required attributes, enums, lengths, and cross-table rules must be validated in Lambda.

#### `securecare-patients`

| Attribute | DynamoDB type | Required | Rule |
|---|---|---:|---|
| `patient_id` | S | Yes, PK | Cognito `sub`; immutable and identical to the authenticated principal |
| `fullName` | S | Yes | 1–150 chars; initially Cognito `name`, otherwise a safe display fallback; PII |
| `dateOfBirth` | S | No | `YYYY-MM-DD`; PII; collected later through an authorized profile update |
| `email` | S | Yes | normalized Cognito `email` claim; PII |
| `phone` | S | No | normalized international format; PII; collected later through an authorized profile update |
| `createdAt` | S | Yes | ISO-8601 UTC |

#### `securecare-assignments`

| Attribute | DynamoDB type | Required | Rule |
|---|---|---:|---|
| `clinician_id` | S | Yes, PK | Doctor Cognito `sub` |
| `patient_id` | S | Yes, SK | References `securecare-patients.patient_id` |
| `assigned_at` | S | Yes | ISO-8601 UTC |

GSI `ByPatient`: PK `patient_id` (S), SK `clinician_id` (S), projection `ALL`.

#### `securecare-appointments`

| Attribute | DynamoDB type | Required | Rule |
|---|---|---:|---|
| `appointment_id` | S | Yes, PK | UUID; immutable |
| `patient_id` | S | Yes | Patient ID |
| `clinician_id` | S | Yes | Doctor Cognito `sub` |
| `startsAt` | S | Yes | ISO-8601 UTC, normalized with `Z` |
| `day` | S | Yes | UTC date `YYYY-MM-DD`, derived from `startsAt` |
| `visitType` | S | Yes | `consultation`, `follow_up`, `lab_visit` |
| `status` | S | Yes | `BOOKED`, `CANCELLED`, `COMPLETED` |
| `createdBy` | S | Yes | Cognito `sub` of creator |
| `createdAt` | S | Yes | ISO-8601 UTC |

GSIs (projection `ALL`):
- `ByPatient`: PK `patient_id`, SK `startsAt`.
- `ByDoctor`: PK `clinician_id`, SK `startsAt`.
- `ByDay`: PK `day`, SK `startsAt`.

#### `securecare-visit-notes`

| Attribute | DynamoDB type | Required | Rule |
|---|---|---:|---|
| `patient_id` | S | Yes, PK | Patient ID; existing key |
| `note_id` | S | Yes, SK | `<UTC ISO timestamp>#<UUID>`; existing key |
| `clinician_id` | S | Yes | Author's Cognito `sub` |
| `title` | S | Yes | 1–120 chars; PHI |
| `note` | S | Yes | 1–5000 chars; PHI |
| `created_at` | S | Yes | ISO-8601 UTC |
| `updated_at` | S | No | ISO-8601 UTC; omit until updated |

No GSI. Query the base table using `patient_id`; set `ScanIndexForward=false` for newest-first ordering.

#### `securecare-files`

| Attribute | DynamoDB type | Required | Rule |
|---|---|---:|---|
| `fileId` | S | Yes, PK | UUID |
| `patient_id` | S | Yes | Patient ID |
| `objectKey` | S | Yes | Private S3 object key; never return bucket internals unnecessarily |
| `fileName` | S | Yes | Sanitized basename, max 100 chars |
| `contentType` | S | Yes | PDF/PNG/JPEG allowlist |
| `sizeBytes` | N | Yes | 1–10,485,760 for 10 MiB limit |
| `status` | S | Yes | `PENDING_SCAN`, `CLEAN`, `QUARANTINED` |
| `uploadedBy` | S | Yes | Cognito `sub` |
| `createdAt` | S | Yes | ISO-8601 UTC |

GSI `ByPatient`: PK `patient_id` (S), SK `createdAt` (S), projection `ALL`.

#### `securecare-audit`

| Attribute | DynamoDB type | Required | Rule |
|---|---|---:|---|
| `patient_id` | S | Yes, PK | Patient ID; use literal `SYSTEM` for system-wide events without a patient |
| `event_id` | S | Yes, SK | `<UTC ISO timestamp with milliseconds>#<UUID>`; existing key |
| `day` | S | Yes | UTC `YYYY-MM-DD` |
| `timestamp` | S | Yes | ISO-8601 UTC |
| `actor_id` | S | Yes | Cognito `sub` or service principal label |
| `actor_role` | S | Yes | `patient`, `doctor`, `staff`, `admin` (service events may use `system`, not a user role) |
| `action` | S | Yes | Controlled event name |
| `outcome` | S | Yes | `ALLOWED` or `DENIED` |
| `resource_type` | S | No | e.g. `patient`, `appointment`, `visit_note`, `file` |
| `resource_id` | S | No | affected ID; avoid clinical text |
| `source_ip` | S | Yes | request source IP; may be `unknown` for internal jobs |
| `request_id` | S | Yes | API Gateway request ID or correlation ID |
| `detail` | M | No | structured, non-clinical metadata only; never store PHI/secrets |
| `expiresAt` | N | Yes | Unix epoch seconds; TTL target approximately 5 years |

GSI `ByDay`: PK `day` (S), SK `event_id` (S), projection `ALL`. TTL attribute: `expiresAt` (Number). **Current account state supplied by owner: TTL is OFF.** Enable it only after confirming the retention policy and verifying that all existing/new `expiresAt` values are Unix epoch seconds (Number). TTL deletion is asynchronous; do not promise deletion at an exact instant.

#### `securecare-data-requests`

This is the privacy-request tracking table for patient data export and erasure. Create it as a new table; it does not replace or modify any of the six existing tables.

| Attribute | DynamoDB type | Required | Rule |
|---|---|---:|---|
| `patient_id` | S | Yes, PK | Patient owning the request; derive from trusted identity mapping, never trust request body |
| `request_id` | S | Yes, SK | `<UTC ISO timestamp>#<UUID>`; unique within patient partition |
| `request_type` | S | Yes | `EXPORT` or `ERASURE` |
| `status` | S | Yes | `PENDING_APPROVAL`, `APPROVED`, `PROCESSING`, `COMPLETED`, or `REJECTED` |
| `reason` | S | No | Optional for EXPORT; required by application policy for ERASURE |
| `requested_at` | S | Yes | ISO-8601 UTC timestamp |
| `approved_by` | S | No | Cognito `sub` of authorized approver; omit until approved |
| `completed_at` | S | No | ISO-8601 UTC timestamp; omit until completed |
| `export_url` | S | No | Short-lived pre-signed URL; store only while valid/needed and never log it |

Primary key:
- Partition key: `patient_id` (String).
- Sort key: `request_id` (String), format `<UTC ISO timestamp>#<UUID>`.

Optional/recommended GSI `ByStatus`:
- Partition key: `status` (String).
- Sort key: `requested_at` (String).
- Projection: `ALL`.
- Use for administrative status queues only if the index is actually created and reaches `ACTIVE`. Do not assume it exists merely because it is documented. If using this GSI, IAM `dynamodb:Query` permission must include its index ARN in addition to the base table ARN; DynamoDB authorizes GSI queries against the index ARN.

Application constraints:
- `request_type` and `status` values are allowlisted exactly as above.
- A patient can create/read only requests in their own `patient_id` partition.
- Only authorized administrators/compliance operators can approve/reject requests; approval identity is taken from Cognito claims.
- `PROCESSING` and `COMPLETED` transitions must be performed by trusted backend workflow logic with conditional updates.
- Do not expose an `export_url` to another patient or persist a long-lived URL.
- The table persists tracking state; it does not itself perform export, erasure, legal approval, or asynchronous processing.
- Keep audit evidence in `securecare-audit`; do not delete audit records as part of patient erasure.

### 1.4 Critical schema compatibility checks

Before building Lambdas, open DynamoDB → Tables → each table → **Indexes** and compare the live AWS key names with section 1.3. A DynamoDB GSI key schema cannot be edited in place; a GSI with wrong key attributes must be replaced/recreated after a data/index migration. Do not delete or recreate the three protected base tables.

The screenshot previously supplied confirms these existing primary keys:
- assignments: `clinician_id` / `patient_id`;
- visit-notes: `patient_id` / `note_id`;
- audit: `patient_id` / `event_id`.

It does not prove the exact GSI key names. Verify every GSI's partition key, sort key, projection, and `ACTIVE` status before proceeding.

---

## 2. Create/verify Cognito groups and user pool

If Cognito is already configured, verify rather than recreate it.

**Confirmed Cognito deployment values:**

| Setting | Value |
|---|---|
| Region | `eu-west-1` |
| User Pool ID | `eu-west-1_S51fCYW5c` |
| User Pool ARN | `arn:aws:cognito-idp:eu-west-1:199329817097:userpool/eu-west-1_S51fCYW5c` |
| App Client ID | `265sf66rn74fpel2s798v26nd4` |
| App Client type | **Not confirmed** — inspect whether this is a public SPA client or confidential client |
| Cognito domain | `https://eu-west-1s51fcyw5c.auth.eu-west-1.amazoncognito.com` |
| MFA | Required; authenticator app only (as supplied) |
| Groups | `patient`, `doctor`, `staff`, `admin` |
| Self-registration | Enabled for patient onboarding only |
| Post Confirmation trigger | `securecare-cognito-sync` / `PostConfirmation_ConfirmSignUp` |

#### Hybrid registration security model (mandatory)

- Self-registration remains enabled in Cognito only to support patients. A successful external sign-up creates an unprivileged Cognito user; the `securecare-cognito-sync` Post Confirmation trigger assigns that user to the `patient` group.
- The trigger must process only `event.triggerSource == "PostConfirmation_ConfirmSignUp"`. It must ignore `ConfirmForgotPassword` and any other Post Confirmation source. It must not grant a role based on user-supplied attributes, metadata, request parameters, or group names.
- A self-registered account can never choose or escalate to `doctor`, `staff`, or `admin`. Do not expose `AdminAddUserToGroup` through public API routes.
- `doctor`, `staff`, and `admin` accounts are provisioned only by a trusted administrator through Cognito Console or a protected administrative workflow using `AdminCreateUser` followed by `AdminAddUserToGroup`. Exactly one application group is assigned per account. After group provisioning, the user must authenticate again or refresh tokens before the new `cognito:groups` claim appears in a newly issued token.
- Configure the Cognito trigger in User Pool → User pool properties / Lambda triggers → Post confirmation. Select only the `securecare-cognito-sync` Lambda. Cognito must be permitted to invoke that function; use the console integration flow or a narrowly scoped Lambda resource-based permission for this User Pool.
- The trigger's DynamoDB `PutItem` must use `ConditionExpression="attribute_not_exists(patient_id)"`, making retries safe and preventing overwrite of an existing profile. In the Cognito event, read `sub`, `email`, and `name` from `request.userAttributes`; do not expect a JWT to exist inside this trigger. The baseline item uses `patient_id=sub`, `fullName=name` (or a safe fallback), `email=email`, and `createdAt` UTC. `dateOfBirth` and `phone` are optional until collected later. Treat a conditional-check failure as an idempotent retry/race and return the Cognito event successfully after verifying the row exists.

Do not create a second User Pool, App Client, or API Gateway API. Verify the existing App Client authentication/OAuth settings and callback URLs. The supplied production frontend is `https://outship.me`; add the app subdomain only if that is the actual deployed frontend origin.

1. AWS Console → **Amazon Cognito** → **User pools** → open the SecureCare pool.
2. Verify the supplied MFA setting: Required, authenticator app only. Do not weaken this setting during setup. Confirm the configured MFA factor is TOTP/authenticator app and that recovery flows are appropriately protected.
3. Open **Groups** → verify that exactly these application groups exist: `patient`, `doctor`, `staff`, `admin`. The owner confirmed these groups already exist; do not create duplicates.
4. Put each test user in exactly one group. Do not let users self-assign groups.
5. Open **App integration** → app client. For a browser SPA use Authorization Code Grant with PKCE, no client secret, and only the required callback/sign-out URLs. Add local development callback `http://localhost:3000/callback` and sign-out URL `http://localhost:3000`. Add the production callback URL using the confirmed frontend route under `https://outship.me` (or the chosen app subdomain) and the exact production sign-out origin; callback path is still to be verified.
6. Under sign-up settings, keep self-registration enabled for patient onboarding. Do not create a public role-selection flow or allow client-controlled group assignment. The Post Confirmation trigger is the sole automatic group-assignment path for self-signups.
7. Record the User Pool ID and ARN.
8. Make sure the token presented to the REST API is the Cognito **ID token** when the authorizer has no OAuth scopes. The backend must still parse `cognito:groups` and enforce object-level access. Cognito validates identity; it does not decide which patient rows a doctor may read.

---

## 3. S3 buckets for patient files (if file feature is enabled)

The two buckets already exist according to the supplied account details:
- Upload bucket: `securecare-uploads-199329817097` (ARN: `arn:aws:s3:::securecare-uploads-199329817097`) for untrusted incoming files.
- Clean bucket: `securecare-clean-199329817097` (ARN: `arn:aws:s3:::securecare-clean-199329817097`) for files that pass a trusted malware/content validation workflow.

Do not create duplicate buckets. Open each existing bucket and verify the following settings:
1. S3 → **Buckets** → open the bucket → **Properties**.
2. Verify the bucket Region is `eu-west-1`.
3. Verify **Block all public access** is enabled.
4. Verify bucket versioning; enable it only after confirming the recovery/retention decision.
5. Supplied encryption key: `arn:aws:kms:eu-west-1:199329817097:key/a5a38cac-f23c-4cbc-8524-8b5de906cb82`. Verify each bucket actually has default SSE-KMS enabled with this key; the supplied value alone does not prove the live bucket encryption setting.
6. Do not add public bucket policies.
7. Configure S3 CORS only for the actual frontend origin (`https://outship.me`, or `https://app.outship.me` if that is the deployed frontend). Upload bucket: `PUT` only. Clean bucket: `GET` only. Do not use `*` as AllowedOrigin in production.
8. Add lifecycle rules only after legal retention requirements are decided.

**File trust rule:** new uploads remain `PENDING_SCAN`; do not issue download URLs until a trusted backend process marks the object `CLEAN`. `QUARANTINED` files are never downloadable. There is no Scanner application role or public scan endpoint. Malware scanning is currently **NOT CREATED** in the supplied account state. Keep every new upload at `PENDING_SCAN`; disable download URL issuance entirely until a trusted scan workflow is implemented and tested. Do not let a client or ordinary staff user set `status=CLEAN`.

---

## 4. Create CloudWatch log groups

1. Open **CloudWatch** → **Logs** → **Log groups** → **Create log group**.
2. Create the following log groups if they do not already exist. Suggested development retention is 90 days (proposal only; owner has not confirmed a retention period). Set the final retention after the project policy is approved:

```
/aws/lambda/securecare-patients
/aws/lambda/securecare-assignments
/aws/lambda/securecare-appointments
/aws/lambda/securecare-visit-notes
/aws/lambda/securecare-files
/aws/lambda/securecare-export
/aws/lambda/securecare-erase
/aws/lambda/securecare-audit
/aws/lambda/securecare-cognito-sync
/aws/apigateway/securecare-access
```

3. Copy the API access log group ARN for API Gateway stage setup.

**Current state:** Audit TTL is reported OFF. Do not assume it is enabled. After the retention period is approved, open DynamoDB → `securecare-audit` → Additional settings / Time to Live → Enable TTL, enter `expiresAt`, and confirm the attribute is a Number (Unix epoch seconds) in written items.
4. Lambda execution roles will receive `logs:CreateLogStream` and `logs:PutLogEvents` only for their own log group. The Cognito-sync role additionally receives `logs:CreateLogGroup` on its own log-group ARN pattern as specified in section 5.4.I. Because the groups already exist, do not grant `logs:CreateLogGroup` to every function.
5. Never log full request bodies, passwords, tokens, note text, date of birth, or file contents. Log IDs, outcome, latency, request ID, and non-sensitive event metadata only.

---

## 5. IAM — create one execution role per Lambda

### 5.1 Important IAM model

There are two separate permission layers:

1. **Lambda execution role (IAM):** which AWS resources/actions that function can call. Create one role per Lambda, not one role per application user.
2. **Application authorization (Python code):** which patient/doctor/resource the signed-in user may access. This must check the Cognito `sub`, the single role group, ownership, and `securecare-assignments` relationship on every request.

Do not attach DynamoDB permissions to Cognito groups and do not give browser users direct DynamoDB credentials. API Gateway invokes Lambda; Lambda accesses DynamoDB.

### 5.2 Create each role in the console

Repeat for each of the nine execution roles in the table below:

1. IAM → **Roles** → **Create role**.
2. Trusted entity type: **AWS service**.
3. Use case: **Lambda** → Next.
4. Do not attach broad managed policies such as `AmazonDynamoDBFullAccess` or `AdministratorAccess`.
5. Role name exactly as in the table → Create role.
6. Open the role → Permissions → Add permissions → Create inline policy → JSON.
7. Paste the account-specific policy from section 5.4 exactly as written; the account ID, Region, User Pool ARN, KMS ARN, and bucket names are already fixed to this deployment baseline. Save as `securecare-least-privilege`.
8. Trust relationship must allow `lambda.amazonaws.com` to call `sts:AssumeRole`. Do not add Cognito users/groups to the trust relationship.

| Lambda | Execution role |
|---|---|
| securecare-patients | `securecare-patients-role` |
| securecare-assignments | `securecare-assignments-role` |
| securecare-appointments | `securecare-appointments-role` |
| securecare-visit-notes | `securecare-visit-notes-role` |
| securecare-files | `securecare-files-role` |
| securecare-export | `securecare-export-role` |
| securecare-erase | `securecare-erase-role` |
| securecare-audit | `securecare-audit-role` |
| securecare-cognito-sync | `securecare-cognito-sync-role` |

### 5.3 ARN placeholders

- Table ARN: `arn:aws:dynamodb:eu-west-1:199329817097:table/TABLE_NAME`
- Index ARN: `arn:aws:dynamodb:eu-west-1:199329817097:table/TABLE_NAME/index/INDEX_NAME`
- Log group ARN pattern: `arn:aws:logs:eu-west-1:199329817097:log-group:/aws/lambda/FUNCTION_NAME:*`
- S3 object ARN: `arn:aws:s3:::BUCKET_NAME/patients/*`

Do not include `KMS` permissions in every Lambda role merely because DynamoDB is encrypted with a customer-managed key. DynamoDB performs server-side encryption transparently for normal table API calls. Add KMS permissions only to a workload that directly calls KMS or signs S3 requests using SSE-KMS, and only after checking the bucket/key policy.

### 5.4 Inline policies — one policy per Lambda

Paste these nine policies as the v5 console baseline. They are reconciled to the Python handlers/services and repository policy files. Signed pagination uses `common/cursors.py` in assignments, appointments, visit-notes, files, and audit; only those five roles receive `secretsmanager:GetSecretValue`. Create the secret before saving these policies, and replace `SECRET_NAME_AND_RANDOM_SUFFIX` in each cursor statement with the exact ARN shown in Secrets Manager. Set that same exact ARN in the corresponding Lambda environment variable. Do not save a wildcard secret resource in production. `patients` does not use the signed cursor helper.

**Reconciled differences:** the checked-in patients policy lacked `dynamodb:PutItem` used by lazy baseline-profile provisioning and granted cursor-secret access although the patient handler does not use signed cursors; v5 adds the scoped `PutItem` and removes the unused secret grant. The checked-in appointments policy was missing `dynamodb:TransactWriteItems` although the appointment service performs a transaction across appointments and assignments; v5 adds that action scoped only to those two table ARNs. The checked-in erase policy granted destructive DynamoDB and S3 actions, but current `handlers.erase_data` / `services.erasure_service` only create/read pending request records and fail closed on approve/execute. The v5 erase policy therefore removes unused delete rights from this API role. Do not enable destructive erasure through this role; implement a separately approved worker and role if governance later authorizes it. Synchronize the affected `deployment/iam_policies/*.json` artifacts before the next package/IaC release.

The files-role KMS permissions are scoped to the supplied key and S3 via-service condition; verify the key policy and bucket encryption. Application audit access remains append-only (`PutItem`); do not grant `UpdateItem` or `DeleteItem` on `securecare-audit`.

#### A. `securecare-patients-role`

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "LambdaCloudWatchLogs",
      "Effect": "Allow",
      "Action": [
        "logs:CreateLogStream",
        "logs:PutLogEvents"
      ],
      "Resource": "arn:aws:logs:eu-west-1:199329817097:log-group:/aws/lambda/securecare-patients:*"
    },
    {
      "Sid": "PatientsTableReadUpdate",
      "Effect": "Allow",
      "Action": [
        "dynamodb:GetItem",
        "dynamodb:PutItem",
        "dynamodb:UpdateItem"
      ],
      "Resource": "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-patients"
    },
    {
      "Sid": "AssignmentsCheckForDoctorAccess",
      "Effect": "Allow",
      "Action": [
        "dynamodb:GetItem"
      ],
      "Resource": "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-assignments"
    },
    {
      "Sid": "AuditReadPatientPartitionAndAppend",
      "Effect": "Allow",
      "Action": [
        "dynamodb:Query",
        "dynamodb:PutItem"
      ],
      "Resource": "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-audit"
    }
  ]
}
```
#### B. `securecare-assignments-role`

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "LambdaCloudWatchLogs",
      "Effect": "Allow",
      "Action": [
        "logs:CreateLogStream",
        "logs:PutLogEvents"
      ],
      "Resource": "arn:aws:logs:eu-west-1:199329817097:log-group:/aws/lambda/securecare-assignments:*"
    },
    {
      "Sid": "AssignmentsTableAccess",
      "Effect": "Allow",
      "Action": [
        "dynamodb:GetItem",
        "dynamodb:PutItem",
        "dynamodb:DeleteItem",
        "dynamodb:Query"
      ],
      "Resource": "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-assignments"
    },
    {
      "Sid": "AssignmentsByPatientGSI",
      "Effect": "Allow",
      "Action": [
        "dynamodb:Query"
      ],
      "Resource": "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-assignments/index/ByPatient"
    },
    {
      "Sid": "VerifyPatientExists",
      "Effect": "Allow",
      "Action": [
        "dynamodb:GetItem"
      ],
      "Resource": "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-patients"
    },
    {
      "Sid": "HydratePatientNames",
      "Effect": "Allow",
      "Action": [
        "dynamodb:BatchGetItem"
      ],
      "Resource": "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-patients"
    },
    {
      "Sid": "ClinicianDirectory",
      "Effect": "Allow",
      "Action": [
        "cognito-idp:AdminGetUser"
      ],
      "Resource": "arn:aws:cognito-idp:eu-west-1:199329817097:userpool/eu-west-1_S51fCYW5c"
    },
    {
      "Sid": "AuditAppendOnly",
      "Effect": "Allow",
      "Action": [
        "dynamodb:PutItem"
      ],
      "Resource": "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-audit"
    },
    {
      "Sid": "CursorSigningKeyReadOnly",
      "Effect": "Allow",
      "Action": [
        "secretsmanager:GetSecretValue"
      ],
      "Resource": "arn:aws:secretsmanager:eu-west-1:199329817097:secret:securecare/cursor-hmac-SECRET_NAME_AND_RANDOM_SUFFIX"
    }
  ]
}
```
#### C. `securecare-appointments-role`

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "LambdaCloudWatchLogs",
      "Effect": "Allow",
      "Action": [
        "logs:CreateLogStream",
        "logs:PutLogEvents"
      ],
      "Resource": "arn:aws:logs:eu-west-1:199329817097:log-group:/aws/lambda/securecare-appointments:*"
    },
    {
      "Sid": "AppointmentsTableAccess",
      "Effect": "Allow",
      "Action": [
        "dynamodb:GetItem",
        "dynamodb:PutItem",
        "dynamodb:UpdateItem"
      ],
      "Resource": "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-appointments"
    },
    {
      "Sid": "AppointmentsGSIsQuery",
      "Effect": "Allow",
      "Action": [
        "dynamodb:Query"
      ],
      "Resource": [
        "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-appointments/index/ByPatient",
        "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-appointments/index/ByDoctor",
        "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-appointments/index/ByDay"
      ]
    },
    {
      "Sid": "AtomicAppointmentAndAssignmentWrites",
      "Effect": "Allow",
      "Action": "dynamodb:TransactWriteItems",
      "Resource": [
        "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-appointments",
        "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-assignments"
      ]
    },
    {
      "Sid": "VerifyPatientAndAssignment",
      "Effect": "Allow",
      "Action": [
        "dynamodb:GetItem"
      ],
      "Resource": [
        "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-patients",
        "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-assignments"
      ]
    },
    {
      "Sid": "HydratePatientNames",
      "Effect": "Allow",
      "Action": [
        "dynamodb:BatchGetItem"
      ],
      "Resource": "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-patients"
    },
    {
      "Sid": "UpsertAssignmentLinkOnBooking",
      "Effect": "Allow",
      "Action": [
        "dynamodb:PutItem"
      ],
      "Resource": "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-assignments"
    },
    {
      "Sid": "ClinicianDirectory",
      "Effect": "Allow",
      "Action": [
        "cognito-idp:ListUsersInGroup",
        "cognito-idp:AdminGetUser"
      ],
      "Resource": "arn:aws:cognito-idp:eu-west-1:199329817097:userpool/eu-west-1_S51fCYW5c"
    },
    {
      "Sid": "AuditAppendOnly",
      "Effect": "Allow",
      "Action": [
        "dynamodb:PutItem"
      ],
      "Resource": "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-audit"
    },
    {
      "Sid": "CursorSigningKeyReadOnly",
      "Effect": "Allow",
      "Action": [
        "secretsmanager:GetSecretValue"
      ],
      "Resource": "arn:aws:secretsmanager:eu-west-1:199329817097:secret:securecare/cursor-hmac-SECRET_NAME_AND_RANDOM_SUFFIX"
    }
  ]
}
```
#### D. `securecare-visit-notes-role`

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "LambdaCloudWatchLogs",
      "Effect": "Allow",
      "Action": [
        "logs:CreateLogStream",
        "logs:PutLogEvents"
      ],
      "Resource": "arn:aws:logs:eu-west-1:199329817097:log-group:/aws/lambda/securecare-visit-notes:*"
    },
    {
      "Sid": "VisitNotesAppendAndReadOnly",
      "Effect": "Allow",
      "Action": [
        "dynamodb:GetItem",
        "dynamodb:PutItem",
        "dynamodb:Query"
      ],
      "Resource": "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-visit-notes"
    },
    {
      "Sid": "VerifyPatientAndAssignment",
      "Effect": "Allow",
      "Action": [
        "dynamodb:GetItem"
      ],
      "Resource": [
        "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-patients",
        "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-assignments"
      ]
    },
    {
      "Sid": "AuditAppendOnly",
      "Effect": "Allow",
      "Action": [
        "dynamodb:PutItem"
      ],
      "Resource": "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-audit"
    },
    {
      "Sid": "CursorSigningKeyReadOnly",
      "Effect": "Allow",
      "Action": [
        "secretsmanager:GetSecretValue"
      ],
      "Resource": "arn:aws:secretsmanager:eu-west-1:199329817097:secret:securecare/cursor-hmac-SECRET_NAME_AND_RANDOM_SUFFIX"
    }
  ]
}
```
#### E. `securecare-files-role`

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "LambdaCloudWatchLogs",
      "Effect": "Allow",
      "Action": [
        "logs:CreateLogStream",
        "logs:PutLogEvents"
      ],
      "Resource": "arn:aws:logs:eu-west-1:199329817097:log-group:/aws/lambda/securecare-files:*"
    },
    {
      "Sid": "FilesTableAccess",
      "Effect": "Allow",
      "Action": [
        "dynamodb:GetItem",
        "dynamodb:PutItem",
        "dynamodb:UpdateItem"
      ],
      "Resource": "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-files"
    },
    {
      "Sid": "FilesByPatientGSI",
      "Effect": "Allow",
      "Action": [
        "dynamodb:Query"
      ],
      "Resource": "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-files/index/ByPatient"
    },
    {
      "Sid": "VerifyPatientAndAssignment",
      "Effect": "Allow",
      "Action": [
        "dynamodb:GetItem"
      ],
      "Resource": [
        "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-patients",
        "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-assignments"
      ]
    },
    {
      "Sid": "UploadBucketPresignedPutAndHead",
      "Effect": "Allow",
      "Action": [
        "s3:PutObject",
        "s3:GetObject"
      ],
      "Resource": "arn:aws:s3:::securecare-uploads-199329817097/patients/*"
    },
    {
      "Sid": "CleanBucketPresignedGetOnly",
      "Effect": "Allow",
      "Action": [
        "s3:GetObject"
      ],
      "Resource": "arn:aws:s3:::securecare-clean-199329817097/patients/*"
    },
    {
      "Sid": "KmsForS3PresignedOperationsOnly",
      "Effect": "Allow",
      "Action": [
        "kms:GenerateDataKey",
        "kms:Decrypt"
      ],
      "Resource": "arn:aws:kms:eu-west-1:199329817097:key/a5a38cac-f23c-4cbc-8524-8b5de906cb82",
      "Condition": {
        "StringEquals": {
          "kms:ViaService": "s3.eu-west-1.amazonaws.com"
        }
      }
    },
    {
      "Sid": "AuditAppendOnly",
      "Effect": "Allow",
      "Action": [
        "dynamodb:PutItem"
      ],
      "Resource": "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-audit"
    },
    {
      "Sid": "CursorSigningKeyReadOnly",
      "Effect": "Allow",
      "Action": [
        "secretsmanager:GetSecretValue"
      ],
      "Resource": "arn:aws:secretsmanager:eu-west-1:199329817097:secret:securecare/cursor-hmac-SECRET_NAME_AND_RANDOM_SUFFIX"
    }
  ]
}
```
#### F. `securecare-export-role`

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "LambdaCloudWatchLogs",
      "Effect": "Allow",
      "Action": [
        "logs:CreateLogStream",
        "logs:PutLogEvents"
      ],
      "Resource": "arn:aws:logs:eu-west-1:199329817097:log-group:/aws/lambda/securecare-export:*"
    },
    {
      "Sid": "ReadOwnPatientProfile",
      "Effect": "Allow",
      "Action": [
        "dynamodb:GetItem"
      ],
      "Resource": "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-patients"
    },
    {
      "Sid": "ReadOwnAppointmentsByPatient",
      "Effect": "Allow",
      "Action": [
        "dynamodb:Query"
      ],
      "Resource": "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-appointments/index/ByPatient"
    },
    {
      "Sid": "ReadOwnVisitNotes",
      "Effect": "Allow",
      "Action": [
        "dynamodb:Query"
      ],
      "Resource": "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-visit-notes"
    },
    {
      "Sid": "ReadOwnFileMetadata",
      "Effect": "Allow",
      "Action": [
        "dynamodb:Query"
      ],
      "Resource": "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-files/index/ByPatient"
    },
    {
      "Sid": "DataRequestsReadWrite",
      "Effect": "Allow",
      "Action": [
        "dynamodb:PutItem",
        "dynamodb:GetItem",
        "dynamodb:UpdateItem",
        "dynamodb:Query"
      ],
      "Resource": "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-data-requests"
    },
    {
      "Sid": "AuditAppendOnly",
      "Effect": "Allow",
      "Action": [
        "dynamodb:PutItem"
      ],
      "Resource": "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-audit"
    }
  ]
}
```
#### G. `securecare-erase-role`

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "LambdaCloudWatchLogs",
      "Effect": "Allow",
      "Action": [
        "logs:CreateLogStream",
        "logs:PutLogEvents"
      ],
      "Resource": "arn:aws:logs:eu-west-1:199329817097:log-group:/aws/lambda/securecare-erase:*"
    },
    {
      "Sid": "PendingErasureRequestTracking",
      "Effect": "Allow",
      "Action": [
        "dynamodb:PutItem",
        "dynamodb:GetItem",
        "dynamodb:Query"
      ],
      "Resource": "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-data-requests"
    },
    {
      "Sid": "AuditAppendOnly",
      "Effect": "Allow",
      "Action": "dynamodb:PutItem",
      "Resource": "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-audit"
    }
  ]
}
```
The current `securecare-erase` handler persists `PENDING_APPROVAL`; no data is deleted. The policy deliberately grants no data-delete, S3-delete, or update permission.
#### H. `securecare-audit-role`

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "LambdaCloudWatchLogs",
      "Effect": "Allow",
      "Action": [
        "logs:CreateLogStream",
        "logs:PutLogEvents"
      ],
      "Resource": "arn:aws:logs:eu-west-1:199329817097:log-group:/aws/lambda/securecare-audit:*"
    },
    {
      "Sid": "AuditReadAndAppendOnly",
      "Effect": "Allow",
      "Action": [
        "dynamodb:Query",
        "dynamodb:PutItem"
      ],
      "Resource": "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-audit"
    },
    {
      "Sid": "AuditByDayGSI",
      "Effect": "Allow",
      "Action": [
        "dynamodb:Query"
      ],
      "Resource": "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-audit/index/ByDay"
    },
    {
      "Sid": "CursorSigningKeyReadOnly",
      "Effect": "Allow",
      "Action": [
        "secretsmanager:GetSecretValue"
      ],
      "Resource": "arn:aws:secretsmanager:eu-west-1:199329817097:secret:securecare/cursor-hmac-SECRET_NAME_AND_RANDOM_SUFFIX"
    }
  ]
}
```
#### I. `securecare-cognito-sync-role`

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "LambdaCloudWatchLogs",
      "Effect": "Allow",
      "Action": [
        "logs:CreateLogStream",
        "logs:PutLogEvents"
      ],
      "Resource": "arn:aws:logs:eu-west-1:199329817097:log-group:/aws/lambda/securecare-cognito-sync:*"
    },
    {
      "Sid": "AddUserToPatientGroup",
      "Effect": "Allow",
      "Action": [
        "cognito-idp:AdminAddUserToGroup"
      ],
      "Resource": "arn:aws:cognito-idp:eu-west-1:199329817097:userpool/eu-west-1_S51fCYW5c"
    },
    {
      "Sid": "CreatePatientProfile",
      "Effect": "Allow",
      "Action": [
        "dynamodb:PutItem"
      ],
      "Resource": "arn:aws:dynamodb:eu-west-1:199329817097:table/securecare-patients"
    }
  ]
}
```

### 5.5 Save and validate policies



For each role:
1. IAM → Roles → open role → Permissions.
2. Expand the inline policy and confirm the table/index ARNs match your Region and account.
3. Confirm no `Action: "*"`, no broad `dynamodb:*`, no `AmazonDynamoDBFullAccess`.
4. Confirm audit write permission is `PutItem` only.
5. Use IAM Policy Validator / Access Analyzer policy validation if available.
6. Save a JSON copy and screenshot under `docs/evidence/api/iam/`.

**Important implementation note:** `Query` against a base table is authorized against the table ARN; `Query` against a GSI needs the index ARN. If Lambda returns `AccessDeniedException`, compare the exact resource ARN in the error to the policy. Add only the missing action/resource after confirming it is required.

---

## 6. Create the nine Lambda functions

### 6.1 Prepare the source package

The exact Python source tree in the repository is:

```
api-clean.zip
├── common/
│   ├── __init__.py
│   ├── audit.py
│   ├── auth.py
│   ├── authorization.py
│   ├── cognito.py
│   ├── config.py
│   ├── cursors.py
│   ├── dynamodb.py
│   ├── exceptions.py
│   ├── hydration.py
│   ├── identity.py
│   ├── logging.py
│   ├── privacy_requests.py
│   ├── responses.py
│   ├── s3_storage.py
│   ├── security.py
│   └── validation.py
├── handlers/
│   ├── __init__.py
│   ├── appointments.py
│   ├── assignments.py
│   ├── audit_log.py
│   ├── cognito_sync.py
│   ├── erase_data.py
│   ├── export_data.py
│   ├── files.py
│   ├── patients.py
│   └── visit_notes.py
├── services/
│   ├── __init__.py
│   ├── appointment_service.py
│   ├── assignment_service.py
│   ├── audit_service.py
│   ├── erasure_service.py
│   ├── export_service.py
│   ├── file_service.py
│   ├── patient_service.py
│   └── visit_note_service.py
└── models/
    ├── __init__.py
    ├── appointment.py
    ├── audit_event.py
    ├── file.py
    ├── patient.py
    └── visit_note.py
```

Handlers parse API Gateway REST proxy events, read identity from `event.requestContext.authorizer.claims`, require exactly one Cognito application group, validate body/path/query data again, enforce object-level authorization, audit sensitive actions without logging PHI, and return the Lambda proxy response shape. `securecare-cognito-sync` consumes the Cognito Post Confirmation event and returns without side effects for other trigger sources.

**ZIP packaging contract (mandatory):** only `common/`, `handlers/`, `services/`, and `models/` at ZIP root. No enclosing `src/` folder. Exclude `boto3`, `botocore`, `urllib3`, tests, `.env`, credentials, `.git`, virtual environments, bytecode, caches, local configuration, and build artifacts. The Python 3.12 Lambda runtime supplies the AWS SDK. Verify ZIP contents before upload; the Lambda console does not implement missing business logic.

### 6.2 Create each function

Repeat for all nine functions:
1. AWS Console → **Lambda** → **Functions** → **Create function**.
2. Choose **Author from scratch**.
3. Function name from the inventory in section 0.4.
4. Runtime: **Python 3.12**.
5. Architecture: **arm64**.
6. Expand permissions → **Use an existing role** → select the matching `securecare-...-role`.
7. Create function.
8. Code tab → Upload from → `.zip file` → upload `api-clean.zip` containing only `common/`, `handlers/`, `services/`, and `models/` at the ZIP root → Save.
9. Runtime settings → Edit → set the exact handler from section 0.4 → Save.
10. Configuration → General configuration → Edit → memory/timeout per inventory → Save.
11. Configuration → Environment variables → add values below.
12. Configuration → Monitoring and operations tools → choose the pre-created custom log group matching the function; X-Ray remains off unless its IAM permissions are intentionally added.
13. Configuration → Permissions → verify the execution role is correct.

### 6.3 Environment variables

Set only variables used by each function. Names/defaults below are taken from `common/config.py`, `common/cursors.py`, and `common/responses.py`. Lambda supplies `AWS_REGION`; do not create a nonstandard Region variable. Current source does not read `LOG_LEVEL`, so omit it. Never place passwords, tokens, or the HMAC key value in Lambda configuration.

| Function | Environment variables |
|---|---|
| `securecare-patients` | `PATIENTS_TABLE=securecare-patients`, `AUDIT_TABLE=securecare-audit`, `ALLOWED_ORIGIN=https://outship.me` for separate-origin production |
| `securecare-assignments` | `ASSIGNMENTS_TABLE=securecare-assignments`, `PATIENTS_TABLE=securecare-patients`, `AUDIT_TABLE=securecare-audit`, `USER_POOL_ID=eu-west-1_S51fCYW5c` (Cognito alias), `CURSOR_HMAC_SECRET_ARN=<exact secret ARN>`, `ALLOWED_ORIGIN=https://outship.me` for separate-origin production |
| `securecare-appointments` | `APPOINTMENTS_TABLE=securecare-appointments`, `ASSIGNMENTS_TABLE=securecare-assignments`, `PATIENTS_TABLE=securecare-patients`, `AUDIT_TABLE=securecare-audit`, `USER_POOL_ID=eu-west-1_S51fCYW5c`, `CURSOR_HMAC_SECRET_ARN=<exact secret ARN>`, `ALLOWED_ORIGIN=https://outship.me` for separate-origin production |
| `securecare-visit-notes` | `VISIT_NOTES_TABLE=securecare-visit-notes`, `ASSIGNMENTS_TABLE=securecare-assignments`, `PATIENTS_TABLE=securecare-patients`, `AUDIT_TABLE=securecare-audit`, `CURSOR_HMAC_SECRET_ARN=<exact secret ARN>`, `ALLOWED_ORIGIN=https://outship.me` for separate-origin production |
| `securecare-files` | `FILES_TABLE=securecare-files`, `PATIENTS_TABLE=securecare-patients`, `ASSIGNMENTS_TABLE=securecare-assignments`, `AUDIT_TABLE=securecare-audit`, `UPLOADS_BUCKET=securecare-uploads-199329817097`, `CLEAN_BUCKET=securecare-clean-199329817097`, `KMS_KEY_ARN=arn:aws:kms:eu-west-1:199329817097:key/a5a38cac-f23c-4cbc-8524-8b5de906cb82`, `UPLOAD_URL_TTL=300`, `DOWNLOAD_URL_TTL=120`, `MAX_FILE_SIZE_BYTES=10485760`, `CURSOR_HMAC_SECRET_ARN=<exact secret ARN>`, `ALLOWED_ORIGIN=https://outship.me` for separate-origin production |
| `securecare-export` | `PATIENTS_TABLE=securecare-patients`, `APPOINTMENTS_TABLE=securecare-appointments`, `VISIT_NOTES_TABLE=securecare-visit-notes`, `FILES_TABLE=securecare-files`, `AUDIT_TABLE=securecare-audit`, `REQUESTS_TABLE=securecare-data-requests`, `ALLOWED_ORIGIN=https://outship.me` for separate-origin production |
| `securecare-erase` | `AUDIT_TABLE=securecare-audit`, `REQUESTS_TABLE=securecare-data-requests`, `ALLOWED_ORIGIN=https://outship.me` for separate-origin production. The current handler only persists/reads request records; it does not access patient data tables or S3 for deletion. |
| `securecare-audit` | `AUDIT_TABLE=securecare-audit`, `CURSOR_HMAC_SECRET_ARN=<exact secret ARN>`, `ALLOWED_ORIGIN=https://outship.me` for separate-origin production |
| `securecare-cognito-sync` | `PATIENTS_TABLE=securecare-patients`, `USER_POOL_ID=eu-west-1_S51fCYW5c` |

For local browser development, use `ALLOWED_ORIGIN=http://localhost:3000`. For a separate-origin production frontend, use the exact origin `https://outship.me` or, if actually deployed, `https://app.outship.me`; never use `*`. For same-origin CloudFront routing, omit `ALLOWED_ORIGIN` so Lambda emits no cross-origin CORS headers. Configure API Gateway OPTIONS/gateway responses to match section 8.9. Lambda proxy integrations require the handler to return its own CORS headers for cross-origin responses.

**Other code-supported configuration and defaults:**

| Variable | Code behavior/default | Guidance |
|---|---|---|
| `AWS_REGION`, `AWS_DEFAULT_REGION` | AWS region, fallback `eu-west-1` | Lambda supplies `AWS_REGION`; do not set manually in this account |
| `PATIENTS_TABLE`, `ASSIGNMENTS_TABLE`, `APPOINTMENTS_TABLE`, `VISIT_NOTES_TABLE`, `FILES_TABLE`, `AUDIT_TABLE`, `REQUESTS_TABLE` | SecureCare table names | Explicitly set the applicable names from the function table above |
| `UPLOADS_BUCKET`, `UPLOAD_BUCKET` | Upload bucket; second is legacy alias | Prefer `UPLOADS_BUCKET`; do not set both |
| `CLEAN_BUCKET` | `securecare-clean-199329817097` | Set on files function |
| `KMS_KEY_ARN` | Supplied CMK ARN | Set on files function; bucket/key policies must permit the intended S3 operation |
| `COGNITO_USER_POOL_ID`, `USER_POOL_ID` | Pool ID defaults to `eu-west-1_S51fCYW5c` | Set `USER_POOL_ID` for the trigger and Cognito helper callers; aliases fall back to one another |
| `COGNITO_APP_CLIENT_ID` | App Client ID defaults to `265sf66rn74fpel2s798v26nd4` | Shared config lookup; current handlers need no override |
| `REQUESTS_TABLE` | `securecare-data-requests` | Set on export and erase functions |
| `UPLOAD_URL_TTL`, legacy `PRESIGNED_URL_EXPIRY` | 300 seconds | Prefer `UPLOAD_URL_TTL`; do not set both |
| `DOWNLOAD_URL_TTL` | 120 seconds | Short-lived signed download URL |
| `MAX_FILE_SIZE_BYTES` | 10485760 bytes | 10 MiB limit |
| `AUDIT_RETENTION_DAYS` | 1826 | Sets numeric `expiresAt`; DynamoDB TTL remains off until retention approval |
| `MAX_REQUEST_BODY_BYTES` | 262144 bytes | 256 KiB parser limit; default applies to API functions |
| `IDENTITY_MAPPING_STRATEGY` | `cognito_sub` | Keep default; alternate lookup strategy requires a separately deployed mapping source |
| `ALLOWED_ORIGIN` | Empty by default | Set exact origin only for browser cross-origin requests |
| `CURSOR_HMAC_SECRET_ARN` | Required by signed pagination | Full secret ARN on assignments, appointments, visit-notes, files, audit |

Create a Secrets Manager secret under `securecare/cursor-hmac-` with a cryptographically random `SecretString` of at least 32 characters. Replace the five IAM policy resource placeholders with its exact full ARN, then set that same ARN on the five paginated Lambdas. Keep the secret value out of source and ZIP packages.

### 6.4 Lambda networking

For this first API/DynamoDB implementation, leave Lambda outside a VPC unless the project already has a tested VPC/endpoints design. DynamoDB and S3 are public AWS service endpoints protected by IAM/TLS; a Lambda placed in private subnets without NAT or the required VPC endpoints may lose connectivity. Do not move functions into a VPC just because the database is encrypted.

---

## 7. Lambda application authorization rules

Implement and unit-test these rules in code. IAM alone cannot enforce which patient's item a user may access when the Lambda has access to the whole table.

| Role | Allowed actions | Explicitly denied |
|---|---|---|
| `patient` | Read/update own permitted profile fields; read own appointments, notes, files, and own audit events; request own export/erasure | Read another patient; create/update clinical notes; assign doctors; admin audit search |
| `doctor` | Read assigned patients; read/create visit notes for assigned patients; read assigned appointments/files; manage own schedule only if product rules permit | Access unassigned patients; change assignment ownership; access system-wide audit |
| `staff` | Create/manage appointment logistics; read minimum patient fields needed for operations; create upload requests and view file metadata when authorized | Read/write visit notes; broad patient history; admin assignment management |
| `admin` | Manage assignments and operational data; query audit by day; manage users through controlled admin workflows | No default read access to clinical note bodies; no unrestricted PHI access merely due to admin role |

### 7.1 Required checks

- Resolve role from Cognito group claim; reject missing, multiple, or unknown roles.
- Patient identity comes from token `sub`, not from a caller-supplied `patient_id`.
- For doctor-to-patient access, query `securecare-assignments` with PK `clinician_id = sub` and SK `patient_id = requested patient`. For reverse lookup use GSI `ByPatient`.
- For staff, restrict fields and routes explicitly; do not expose `securecare-visit-notes`.
- Admin access to audit uses `ByDay`; admin does not automatically get visit-note access.
- Never trust a patient/doctor ID in the request body as proof of identity.
- On denied access, return 403 and write a DENIED audit event (without sensitive payload).

### 7.2 Patient profile provisioning and clinician directory

#### `GET /api/patients/me` lazy auto-provisioning fallback

After validating that the caller has exactly the `patient` group, derive `patient_id` exclusively from the verified Cognito JWT `sub`. Perform `GetItem` on `securecare-patients`. If the row is absent, create a baseline profile using a conditional `PutItem` with `ConditionExpression="attribute_not_exists(patient_id)"` and attributes `patient_id=sub`, `fullName=name` (or a safe fallback), `email=email`, and `createdAt` as ISO-8601 UTC. `dateOfBirth` and `phone` remain optional until collected. If a concurrent Post Confirmation trigger created the row, treat the conditional failure as a race: re-read the row and return it. Do not return 404 solely because the profile row has not yet been provisioned.

#### `GET /api/clinicians` discovery contract

`GET /api/clinicians` queries Cognito group `doctor` using `ListUsersInGroup` against User Pool `eu-west-1_S51fCYW5c`. Return:

```json
{
  "items": [
    {
      "clinician_id": "<cognito-sub>",
      "name": "<display-name>",
      "email": "<email>"
    }
  ]
}
```

The `clinician_id` is the Cognito `sub` and is the only identifier accepted by appointment booking. Return only active doctor accounts and only the minimal directory fields. Pagination must follow Cognito's pagination token; do not silently truncate the directory.

#### Patient appointment booking and assignment upsert

A patient may book with any active clinician returned by `/api/clinicians`; a pre-existing row in `securecare-assignments` is not required. Validate that `clinician_id` belongs to an active Cognito user in group `doctor`. Derive the patient's ID from the authenticated `sub`. On successful booking, create the appointment and upsert the `(clinician_id, patient_id)` relationship in `securecare-assignments` in one DynamoDB `TransactWriteItems` operation. Use a deterministic slot identity or a conditional slot-lock strategy so concurrent bookings cannot double-book the same clinician/time. Return `409 Conflict` for an occupied slot. The transaction must ensure that an appointment cannot be created without its corresponding assignment. A cancelled slot may be reused only through an explicit conditional state transition/transaction; never assume a GSI enforces uniqueness.

### 7.3 Audit writer contract

Every function that writes audit should use the same helper and exact attributes:

```python
from datetime import datetime, timezone
import uuid

RETENTION_SECONDS = 1826 * 24 * 60 * 60

def write_audit(table, patient_id, actor_id, actor_role, action, outcome,
                source_ip, request_id, detail=None):
    now = datetime.now(timezone.utc)
    timestamp = now.isoformat(timespec="milliseconds").replace("+00:00", "Z")
    table.put_item(
        Item={
            "patient_id": patient_id or "SYSTEM",
            "event_id": f"{timestamp}#{uuid.uuid4()}",
            "day": timestamp[:10],
            "timestamp": timestamp,
            "actor_id": actor_id,
            "actor_role": actor_role,
            "action": action,
            "outcome": outcome,
            "source_ip": source_ip or "unknown",
            "request_id": request_id,
            "detail": detail or {},
            "expiresAt": int(now.timestamp()) + RETENTION_SECONDS,
        },
        ConditionExpression="attribute_not_exists(event_id)",
    )
```

Do not use `BatchWriteItem` for audit. Do not add `UpdateItem`/`DeleteItem` to the audit execution roles. TTL deletion is asynchronous and is not a substitute for an approved retention policy.

### 7.4 UI hydration contract

List endpoints `GET /api/appointments` and `GET /api/assignments` must return hydrated display fields while preserving raw identifiers. Resolve patient UUIDs server-side using DynamoDB `BatchGetItem` against `securecare-patients`; resolve clinician display names using Cognito `AdminGetUser` lookups and a short-lived in-invocation cache (or a bounded cache with an explicit freshness policy). Each JSON item must include `patient_id`, `patient_name`, `clinician_id`, and `clinician_name` where those identities apply. Do not accept display names from the client as authoritative. BatchGetItem is unordered and may return unprocessed keys; retry `UnprocessedKeys` with bounded exponential backoff and preserve the original item order when hydrating results.

An empty result is a successful empty collection, not a 404:

```json
{
  "items": [],
  "nextToken": null
}
```

Return `200 OK`. For paginated results, `nextToken` is an opaque, integrity-protected encoding of the DynamoDB `LastEvaluatedKey`; never expose a mutable raw key object as a trusted authorization token.

### 7.5 Appointment booking concurrency

A query-then-put sequence can double-book. Do not rely on the GSIs to prevent this. Use a deterministic `appointment_id` derived from `clinician_id + normalized startsAt` (for example, a stable SHA-256 digest encoded as a UUID-compatible identifier) and create the appointment with a conditional `Put` inside the same `TransactWriteItems` call that upserts the assignment. The appointment write must use `attribute_not_exists(appointment_id)` so only one request can claim the clinician/time slot. A transaction cancellation caused by the occupied slot maps to `409 Conflict`; distinguish it from validation or infrastructure failures. If cancelled slots may be reused, implement a deliberate conditional transaction that transitions/replaces the cancelled appointment without allowing two active bookings. Do not add a new DynamoDB table to the seven-table baseline unless the architecture is explicitly revised. Do not claim a GSI enforces uniqueness.

---

## 8. Verify and wire the existing REST API Gateway

### 8.0 Confirmed Cognito authorizer inputs

The owner reports that `securecare-api` is already imported and deployed. Verify Region `eu-west-1`, REST API / Regional endpoint, authorizer `securecare-cognito`, User Pool ARN `arn:aws:cognito-idp:eu-west-1:199329817097:userpool/eu-west-1_S51fCYW5c`, and token source `Authorization` in the live console. Use an ID token with no OAuth scopes; the App Client ID `265sf66rn74fpel2s798v26nd4` is not the provider ARN. Do not create a duplicate API or authorizer. Record live `<API_ID>`, `<API_STAGE>`, and `<API_INVOKE_URL>`.


### 8.1 Verify the already imported API

1. API Gateway → APIs → open existing `securecare-api`; do not create a duplicate.
2. Confirm it is a Regional REST API in `eu-west-1`; record its live API ID, stage, and invoke URL in the deployment profile.
3. Verify the 22 business methods, OPTIONS resources, Cognito authorizer, validator, models, proxy integrations, gateway responses, access logs, disabled cache, and current deployment.
4. The REST API Swagger import must omit `x-amazon-apigateway-security-policy: TLS_1_2`; enforce TLS 1.2+ on the API Gateway Regional custom domain and/or CloudFront viewer policy. These are separate console resources, not created by Swagger import.
5. Reconcile differences deliberately; do not overwrite the deployed API with an unverified local spec. The repository file `openapi/securecare-openapi.yaml` is currently OpenAPI 3.0.1 / version 1.0.0, so it is not the deployed Swagger 2.0 / v4.0.0 artifact described here. Export the deployed API with API Gateway extensions and compare it to the 22-method v4.0.0 contract before making any import/update.

### 8.2 Verify Cognito authorizer

1. In the API left navigation, open **Authorizers** and verify existing `securecare-cognito`; do not create a duplicate.
2. Confirm type **Cognito**, Region `eu-west-1`, the SecureCare User Pool, and token source `Authorization`.
3. With ID-token mode and no scopes, leave token validation empty unless the App Client contract explicitly requires it.
4. Test with a valid Cognito **ID token**; invalid/expired tokens must fail. Repair an incorrect existing authorizer, then redeploy.

For each method in this guide, set Authorization to `securecare-cognito` and leave Authorization Scopes empty. With no scopes, API Gateway uses the identity token. The Lambda still performs role and object-level checks. Do not use a made-up `Bearer` prefix if your REST Cognito authorizer expects the raw token; follow the token format returned by the Cognito test and validate with a real request.

### 8.3 Verify request validators

Open **Request Validators** and verify `validate-body-and-params` exists with body validation ON and query-string/header validation ON. Confirm it is attached to all 22 business methods. Verify the correct body model is attached to each POST/PATCH method. If a validator/model is missing from the imported API, repair the existing API, then redeploy. API Gateway validation is an early filter; Lambda must validate again.

### 8.4 Verify request models

Open **Models** and compare all seven models below against the imported API: `CreateAppointment`, `CreateVisitNote`, `UpdatePatientProfile`, `CreateAssignment`, `RequestUpload`, `UpdateAppointment`, and `EraseRequest`. Content type is `application/json`; schemas use JSON Schema Draft 4 supported by API Gateway REST models. Do not replace or weaken a model unless the backend contract and deployed API are intentionally changed together.

**Model: `CreateAppointment`**

```json
{
  "$schema":"http://json-schema.org/draft-04/schema#",
  "title":"CreateAppointment",
  "type":"object",
  "additionalProperties":false,
  "required":["clinician_id","startsAt","visitType"],
  "properties":{
    "patient_id":{"type":"string","minLength":1,"maxLength":128},
    "clinician_id":{"type":"string","minLength":1,"maxLength":128},
    "startsAt":{"type":"string","minLength":20,"maxLength":35},
    "visitType":{"type":"string","enum":["consultation","follow_up","lab_visit"]}
  }
}
```

For patients, ignore caller-supplied `patient_id` when role is `patient`; derive it from `sub`. Staff/admin may supply patient ID only after backend authorization and validation.

**Model: `CreateVisitNote`**

```json
{
  "$schema":"http://json-schema.org/draft-04/schema#",
  "title":"CreateVisitNote",
  "type":"object",
  "additionalProperties":false,
  "required":["title","note"],
  "properties":{
    "title":{"type":"string","minLength":1,"maxLength":120},
    "note":{"type":"string","minLength":1,"maxLength":5000}
  }
}
```

**Model: `UpdatePatientProfile`**

```json
{
  "$schema":"http://json-schema.org/draft-04/schema#",
  "title":"UpdatePatientProfile",
  "type":"object",
  "additionalProperties":false,
  "minProperties":1,
  "properties":{
    "fullName":{"type":"string","minLength":1,"maxLength":150},
    "email":{"type":"string","minLength":3,"maxLength":254},
    "phone":{"type":"string","minLength":7,"maxLength":25}
  }
}
```

Do not allow a patient to change `patient_id`, `dateOfBirth`, role, group, or `createdAt` through this model.

**Model: `CreateAssignment`**

```json
{
  "$schema":"http://json-schema.org/draft-04/schema#",
  "title":"CreateAssignment",
  "type":"object",
  "additionalProperties":false,
  "required":["clinician_id","patient_id"],
  "properties":{
    "clinician_id":{"type":"string","minLength":1,"maxLength":128},
    "patient_id":{"type":"string","minLength":1,"maxLength":128}
  }
}
```

**Model: `RequestUpload`**

```json
{
  "$schema":"http://json-schema.org/draft-04/schema#",
  "title":"RequestUpload",
  "type":"object",
  "additionalProperties":false,
  "required":["patient_id","fileName","contentType","sizeBytes"],
  "properties":{
    "patient_id":{"type":"string","minLength":1,"maxLength":128},
    "fileName":{"type":"string","minLength":1,"maxLength":100},
    "contentType":{"type":"string","enum":["application/pdf","image/png","image/jpeg"]},
    "sizeBytes":{"type":"integer","minimum":1,"maximum":10485760}
  }
}
```

**Model: `UpdateAppointment`**

```json
{
  "$schema":"http://json-schema.org/draft-04/schema#",
  "title":"UpdateAppointment",
  "type":"object",
  "additionalProperties":false,
  "minProperties":1,
  "properties":{
    "startsAt":{"type":"string","minLength":20,"maxLength":35},
    "visitType":{"type":"string","enum":["consultation","follow_up","lab_visit"]},
    "status":{"type":"string","enum":["BOOKED","CANCELLED","COMPLETED"]}
  }
}
```

**Model: `EraseRequest`**

```json
{
  "$schema":"http://json-schema.org/draft-04/schema#",
  "title":"EraseRequest",
  "type":"object",
  "additionalProperties":false,
  "required":["confirm","reason"],
  "properties":{
    "confirm":{"type":"boolean","enum":[true]},
    "reason":{"type":"string","minLength":5,"maxLength":500}
  }
}
```

### 8.5 API resource tree and complete method matrix

The imported API should already contain this hierarchy. Verify the routes in the console; do not duplicate resources or create a greedy `{proxy+}` route. If repairing a missing path, create only that resource with Proxy resource OFF.

| Resource path | Methods | Lambda | Purpose |
|---|---|---|---|
| `/api/patients/me` | GET, PATCH | `securecare-patients` | Current patient's own profile |
| `/api/patients/{patient_id}` | GET | `securecare-patients` | Authorized doctor/staff/admin limited profile view |
| `/api/assignments` | GET, POST | `securecare-assignments` | Doctor's own assignment list; admin creates assignment |
| `/api/assignments/{patient_id}` | DELETE | `securecare-assignments` | Admin removes a doctor-patient assignment |
| `/api/appointments` | GET, POST | `securecare-appointments` | List appointments / create booking |
| `/api/clinicians` | GET | `securecare-appointments` | Active doctor directory for patient/staff booking UI |
| `/api/appointments/{appointment_id}` | GET, PATCH, DELETE | `securecare-appointments` | Read, update allowed fields, cancel (soft cancel) |
| `/api/visit-notes` | GET | `securecare-visit-notes` | Patient's own notes or doctor's assigned-patient notes via query filters |
| `/api/visit-notes/{patient_id}` | POST | `securecare-visit-notes` | Doctor creates note for assigned patient |
| `/api/visit-notes/{patient_id}/{note_id}` | GET | `securecare-visit-notes` | Read a single note after authorization |
| `/api/files` | GET | `securecare-files` | List authorized file metadata |
| `/api/files/upload-url` | POST | `securecare-files` | Create one short-lived pre-signed upload URL |
| `/api/files/{fileId}/download-url` | GET | `securecare-files` | Create download URL only for CLEAN file |
| `/api/export` | GET | `securecare-export` | Export authenticated patient's own data |
| `/api/erase` | POST | `securecare-erase` | Submit authenticated patient's erasure request and persist a tracking item in `securecare-data-requests` | 
| `/api/requests/{request_id}` | GET | `securecare-export` | Retrieve the authenticated patient's own export/erasure request status; admin compliance oversight |
| `/api/audit` | GET | `securecare-audit` | Admin audit search by day; patient/doctor own events only if explicitly implemented |

The API is larger than the old 12-method draft because it covers patient profile, assignments, appointment lifecycle, visit notes, file workflow, export, erasure, privacy-request tracking, and audit. `GET /api/requests/{request_id}` reads the persisted tracking item from `securecare-data-requests`; it must enforce ownership for patients and compliance oversight authorization for admins. Do not add endpoints without a defined use case, authorization rule, Lambda handler, and test.

### 8.5.1 Resource verification order (parent → child)

Use this parent/child sequence as a verification checklist for the imported API. Do not recreate existing nodes. If a path is absent, select its parent, create only the missing child segment (not the full URL), leave Proxy resource OFF, then verify the resulting path.

| Order | Parent | Child segment | Result |
|---:|---|---|---|
| 1 | `/` | `api` | `/api` |
| 2 | `/api` | `patients` | `/api/patients` |
| 3 | `/api/patients` | `me` | `/api/patients/me` |
| 4 | `/api/patients` | `{patient_id}` | `/api/patients/{patient_id}` |
| 5 | `/api` | `assignments` | `/api/assignments` |
| 6 | `/api/assignments` | `{patient_id}` | `/api/assignments/{patient_id}` |
| 7 | `/api` | `appointments` | `/api/appointments` |
| 8 | `/api/appointments` | `{appointment_id}` | `/api/appointments/{appointment_id}` |
| 9 | `/api` | `visit-notes` | `/api/visit-notes` |
| 10 | `/api/visit-notes` | `{patient_id}` | `/api/visit-notes/{patient_id}` |
| 11 | `/api/visit-notes/{patient_id}` | `{note_id}` | `/api/visit-notes/{patient_id}/{note_id}` |
| 12 | `/api` | `files` | `/api/files` |
| 13 | `/api/files` | `upload-url` | `/api/files/upload-url` |
| 14 | `/api/files` | `{fileId}` | `/api/files/{fileId}` |
| 15 | `/api/files/{fileId}` | `download-url` | `/api/files/{fileId}/download-url` |
| 16 | `/api` | `export` | `/api/export` |
| 17 | `/api` | `erase` | `/api/erase` |
| 18 | `/api` | `audit` | `/api/audit` |
| 19 | `/api` | `requests` | `/api/requests` |
| 20 | `/api/requests` | `{request_id}` | `/api/requests/{request_id}` |
| 21 | `/api` | `clinicians` | `/api/clinicians` |

Note: `/api/files/{fileId}` is a parent resource needed to create `/download-url`; do not add a method to it unless you define one. The resource tree includes `/api/requests/{request_id}` and `/api/clinicians`. The method matrix is authoritative for 22 deployed HTTP methods.

### 8.6 Method settings — repeat for every method

For each existing method, verify settings. If a method is missing, create only that method with its specified verb:
2. Integration type: **Lambda function**.
3. Enable **Lambda proxy integration**.
4. Select the Region and the Lambda function from the method matrix.
5. Under Method Request: Authorization = `securecare-cognito`.
6. Authorization scopes = empty for ID-token mode.
7. Request validator = `validate-body-and-params`.
8. API key required = OFF (Cognito is the user authentication layer; API keys are not user authentication).
9. Add path parameters automatically detected by the resource path.
10. Add query parameters from the table below (mark optional unless stated).
11. For POST/PATCH with a body, add `application/json` and the model named below.
12. Save method. If prompted, allow API Gateway to invoke the selected Lambda. Verify a Lambda resource-based permission was added for `apigateway.amazonaws.com` with a source ARN scoped to this API/stage/method/resource.

#### Exact methods, query strings and models

| # | Method | Resource | Lambda | Query parameters | Body model | Expected success |
|---:|---|---|---|---|---|---|
| 1 | GET | `/api/patients/me` | patients | — | — | 200 |
| 2 | PATCH | `/api/patients/me` | patients | — | `UpdatePatientProfile` | 200 |
| 3 | GET | `/api/patients/{patient_id}` | patients | — | — | 200/403 |
| 4 | GET | `/api/assignments` | assignments | `patient_id` optional; doctors get own assignments | — | 200 |
| 5 | POST | `/api/assignments` | assignments | — | `CreateAssignment` | 201 |
| 6 | DELETE | `/api/assignments/{patient_id}` | assignments | `clinician_id` optional only for admin | — | 204 |
| 7 | GET | `/api/appointments` | appointments | `patient_id`, `clinician_id`, `day`, `status`, `limit`, `nextToken` | — | 200 |
| 8 | POST | `/api/appointments` | appointments | — | `CreateAppointment` | 201/409 |
| 9 | GET | `/api/appointments/{appointment_id}` | appointments | — | — | 200/404 |
| 10 | PATCH | `/api/appointments/{appointment_id}` | appointments | — | `UpdateAppointment` | 200 |
| 11 | DELETE | `/api/appointments/{appointment_id}` | appointments | — | — | 200 (soft-cancel) |
| 12 | GET | `/api/visit-notes` | visit-notes | `patient_id` optional; `limit`, `nextToken` | — | 200/403 |
| 13 | POST | `/api/visit-notes/{patient_id}` | visit-notes | — | `CreateVisitNote` | 201/403 |
| 14 | GET | `/api/visit-notes/{patient_id}/{note_id}` | visit-notes | — | — | 200/403 |
| 15 | GET | `/api/files` | files | `patient_id` optional; `limit`, `nextToken` | — | 200 |
| 16 | POST | `/api/files/upload-url` | files | — | `RequestUpload` | 201 |
| 17 | GET | `/api/files/{fileId}/download-url` | files | — | — | 200/403/409 |
| 18 | GET | `/api/export` | export | `format` optional (`json` only initially) | — | 200/202 |
| 19 | POST | `/api/erase` | erase | — | `EraseRequest` | 200 (synchronous demo workflow) |
| 20 | GET | `/api/audit` | audit | `day` required for admin; `patient_id`, `limit`, `nextToken` | — | 200/403 |
| 21 | GET | `/api/requests/{request_id}` | export (or shared privacy-request lookup handler) | — | — | 200/403/404 |
| 22 | GET | `/api/clinicians` | appointments | — | — | 200 |

The matrix contains **22 business HTTP methods** across the listed resource paths. Local-development `OPTIONS` methods described in section 8.9 are CORS preflight infrastructure methods and are not counted in the 22-method business API baseline. Use this exact matrix as the build source of truth.

**Privacy request tracking behavior:** `GET /api/export` and `POST /api/erase` must persist a tracking item in `securecare-data-requests` using the authenticated patient's `patient_id` and a `request_id` formatted as `<UTC ISO timestamp>#<UUID>`. Both responses must include `request_id` and `status`. Return `200` for the synchronous demo execution path; return `202` when an asynchronous SQS approval/processing workflow is enabled. Do not return `202` merely because a record was written if no asynchronous worker/queue is actually deployed. `GET /api/requests/{request_id}` must query by the caller's trusted patient partition key and request ID; admins may use an explicitly authorized compliance lookup path. A request ID alone is never proof of ownership.

**GET `/api/export` response:** persist an `EXPORT` request record in `securecare-data-requests`; return `request_id` and `status` in the response. `200` is used for synchronous demo execution; `202` is used only when the asynchronous SQS approval/processing workflow is deployed and the request is accepted for background work.

**POST `/api/erase` response (current code):** persist an `ERASURE` item in `securecare-data-requests` with `PENDING_APPROVAL` and return 200 with `request_id` and `status`. Current approve/execute handlers fail closed and no patient data is deleted. Return 202 only when a real asynchronous queue/worker has accepted the request; merely writing a tracking record is not asynchronous acceptance. A tracking item is never legal approval to erase data.

**GET `/api/requests/{request_id}`:** configure Lambda Proxy Integration ON, authorizer `securecare-cognito`, and validator `validate-body-and-params`. It has no request body. Expected outcomes: `200` for an authorized owner/admin, `403` for another patient or a denied role, and `404` when the request does not exist (or use a consistent non-disclosing 404 policy for cross-patient lookups).

**PATCH appointment body:** attach `UpdateAppointment`. It permits only `startsAt`, `visitType`, and `status`; Lambda must still enforce which role may change each field and reject changes to `appointment_id`, `patient_id`, `clinician_id`, `createdBy`, and `createdAt`.

**CORS deployment rule:** use the exact local origin for development; production cross-origin calls allow only `https://outship.me` or the actually deployed `https://app.outship.me`. For same-origin CloudFront, omit Lambda `ALLOWED_ORIGIN` and remove cross-origin headers.

### 8.6.1 Wire newly created Lambdas to the imported API

After creating the nine functions, wire only the eight API handlers into the existing REST API. `securecare-cognito-sync` belongs to the User Pool Post Confirmation trigger and must not be attached to an API method.

For each of the 22 methods in the matrix:
1. API Gateway → `securecare-api` → Resources → select the existing method → Integration Request / Edit.
2. Select Lambda integration in `eu-west-1`, enable **Lambda proxy integration**, and choose the exact function from the matrix. Save.
3. Accept the Console prompt to add Lambda invocation permission, then inspect the function's resource-based policy. It must name `apigateway.amazonaws.com` and scope `AWS:SourceArn` to this API, stage, method, and resource.
4. If the Console did not create the permission, add a per-method permission (unique statement ID) with AWS CLI. Example:

```bash
aws lambda add-permission \
  --function-name securecare-appointments \
  --statement-id apigw-securecare-<STAGE>-post-api-appointments \
  --action lambda:InvokeFunction \
  --principal apigateway.amazonaws.com \
  --source-arn arn:aws:execute-api:eu-west-1:199329817097:<API_ID>/<API_STAGE>/POST/api/appointments \
  --region eu-west-1
```

For a Lambda used by several routes, create a separate narrowly scoped statement for each method/resource or use only the narrowest reviewed route pattern. Do not grant a broad account-wide or all-API permission. This is a Lambda resource-based policy, separate from its execution role.

Attach `securecare-cognito-sync` to the User Pool Post Confirmation trigger separately and grant `cognito-idp.amazonaws.com` invoke permission scoped to the exact User Pool ARN.

After integration/permission changes, redeploy the API to its existing stage (`dev` or `prod`) per section 9.2. If requests return `500 Invalid permissions on Lambda function`, verify the function ARN/Region, `lambda:InvokeFunction` permission, exact `SourceArn`, and stage deployment. A stale deployed stage may still use the previous integration. Do not make the Lambda public to fix this error.

### 8.7 API method-to-role authorization matrix

Cognito authorizer is attached to every route. Lambda code applies the finer rules:

| Route family | Patient | Doctor | Staff | Admin |
|---|---|---|---|---|
| `/patients/me` | GET/PATCH own | 403 | 403 | 403 by default |
| `/patients/{patient_id}` | own only | assigned, limited | limited operational fields | limited operational fields |
| `/assignments` | 403 | GET own | 403 | GET/POST/DELETE |
| `/appointments` | own | own/assigned | GET/POST/PATCH/soft cancel per workflow | operational management |
| `/clinicians` | GET | GET | GET | GET |
| `/visit-notes` | GET own | GET/POST assigned | 403 | 403 by default |
| `/files` | own | assigned | upload/metadata only | metadata only |
| `/export` | own | 403 | 403 | no patient export by default |
| `/erase` | submit own request | 403 | 403 | controlled compliance process only |
| `/requests/{request_id}` | GET own request only | 403 | 403 | GET for compliance oversight |
| `/audit` | own only if implemented | own only if implemented | 403 | GET system audit by day |

### 8.8 Gateway responses

In the already imported API, verify both `DEFAULT_4XX` and `DEFAULT_5XX`. For cross-origin production, set `Access-Control-Allow-Origin` to `'https://outship.me'` (or the exact frontend origin if it is `https://app.outship.me`), `Vary` to `'Origin'`, `Cache-Control` to `'no-store'`, `Access-Control-Allow-Headers` to `'Content-Type,Authorization'`, and `Access-Control-Allow-Methods` to `'GET,POST,PATCH,DELETE,OPTIONS'`. Remove cross-origin CORS headers in same-origin CloudFront mode.

Use this exact `application/json` template for both gateway response types; quotes/special characters in AWS error text are escaped so the response stays valid JSON:

```text
{"error":{"code":"$context.error.responseType","message":"$util.escapeJavaScript($context.error.messageString)","requestId":"$context.requestId"}}
```

Do not return stack traces, raw database errors, or PHI in client-facing messages.

### 8.9 Frontend integration standards

#### Authorization header compatibility

The shared Python authentication middleware must accept both:
- `Authorization: Bearer <JWT>`
- `Authorization: <JWT>` (raw JWT)

Normalize by trimming whitespace and removing a case-insensitive `Bearer ` prefix only when present. Reject empty, malformed, expired, wrong-issuer, wrong-token-use, or wrong-audience tokens. API Gateway's REST Cognito authorizer remains the primary token gate; Lambda must still validate the expected claims and enforce application roles/object ownership. For direct API Gateway REST Cognito authorizer calls, test the raw token format expected by the authorizer; the middleware's Bearer compatibility does not change API Gateway's authorizer contract.

#### CORS: local development, outship.me, and CloudFront

For local browser development at `http://localhost:3000`, set that exact `ALLOWED_ORIGIN` on the eight API Lambdas and use the same origin in OPTIONS and gateway responses.

For a separate-origin production frontend at `https://outship.me`, set `ALLOWED_ORIGIN=https://outship.me` and configure OPTIONS plus `DEFAULT_4XX`/`DEFAULT_5XX` with that exact origin. If the frontend moves to `https://app.outship.me`, update the Lambda variable and every API Gateway CORS response consistently. Include `Vary: Origin` and `Cache-Control: no-store` wherever cross-origin gateway headers are returned. Never use `*` for these authenticated routes.

For same-origin CloudFront, serve the frontend and route `/api/*` through the same distribution so the browser request is same-origin. Omit `ALLOWED_ORIGIN` and remove cross-origin `Access-Control-Allow-*` headers; keep OPTIONS only if the routing requires it. Lambda proxy handlers must return CORS headers for cross-origin success and error responses; API Gateway does not synthesize them for proxy responses.

Avoid a DNS conflict between an apex website and a direct API custom domain. A typical separate-origin topology is frontend `outship.me` on CloudFront and API `api.outship.me` mapped to the Regional API. A same-origin topology uses CloudFront for `outship.me` and routes `/api/*` to API Gateway. Configure API mappings, DNS, CloudFront origins/behaviors, certificates, and TLS separately; the OpenAPI import does not create them.

#### Cognito App Client redirect URLs

The existing App Client `265sf66rn74fpel2s798v26nd4` must include:
- Local callback URL: `http://localhost:3000/callback`
- Local sign-out URL: `http://localhost:3000`
- Production callback URL: the exact CloudFront URL ending in the frontend callback route, to be recorded when known.
- Production sign-out URL: the exact CloudFront frontend origin, to be recorded when known.

Use Authorization Code Grant with PKCE for a browser SPA and no client secret. Redirect URIs must match exactly, including scheme, host, port, and path.

---

## 9. Redeploy the API, logging, throttling

### 9.1 API Gateway CloudWatch role

1. API Gateway console → **Settings** (account-level settings, not the API's settings).
2. Set the CloudWatch log role ARN to a dedicated API Gateway logging role.
3. If no role exists, create a role trusted by `apigateway.amazonaws.com` and attach the AWS-managed `AmazonAPIGatewayPushToCloudWatchLogs` policy. This role is for API Gateway logging only, not Lambda execution.

### 9.2 Deploy or redeploy the existing stage

1. Open the existing `securecare-api` → **Resources**; do not create a duplicate API or stage.
2. After Lambda integrations, permissions, validators, or gateway responses change, choose **Deploy API**.
3. Select the live stage reported by the owner (`dev` or `prod`); do not guess the name. Create a `dev` stage only if the live API has none and the deployment plan explicitly calls for it.
4. Deploy; record the stage invoke URL as `<API_INVOKE_URL>`.
5. Re-deploy after later method/integration changes when required. Stage throttling and logging settings must be verified separately.

### 9.3 Stage logging

1. API → Stages → `<API_STAGE>` (owner reports `dev`/`prod`) → Logs and tracing → Edit.
2. Enable CloudWatch execution logging at `ERROR` or `INFO` during development; avoid data tracing for PHI routes.
3. Enable Access logging.
4. Select `/aws/apigateway/securecare-access` destination ARN.
5. Use JSON format such as:

```json
{"requestId":"$context.requestId","ip":"$context.identity.sourceIp","requestTime":"$context.requestTime","httpMethod":"$context.httpMethod","resourcePath":"$context.resourcePath","status":"$context.status","responseLength":"$context.responseLength","userAgent":"$context.identity.userAgent"}
```

6. Keep **Data tracing OFF**. Save.

### 9.4 Throttling

1. API → Stages → `<API_STAGE>` → Settings / Method settings.
2. Set default throttling to **25 requests/second** and burst **50** as an initial demo limit, then tune based on load tests.
3. Consider stricter throttling on sign-in adjacent and export/erase routes.
4. Save and redeploy if the console indicates a deployment is required.

### 9.5 Caching

Keep API Gateway cache disabled for patient-specific/PHI responses. If caching is introduced later, it must have a carefully designed cache key that includes identity/authorization context; otherwise cross-user data leakage is possible. CloudFront `/api/*` behavior must also disable caching.

### 9.6 Map outship.me through API Gateway and/or CloudFront

Choose and record one front-door topology before changing DNS:

- **Same-origin CloudFront (recommended for a browser frontend):** associate `outship.me` with the CloudFront distribution; configure a `/api/*` behavior whose origin is the API Gateway Regional stage/custom domain; use HTTPS-only to the origin and a TLS 1.2+ viewer policy. Forward `Authorization`, query strings (including signed `nextToken`), and required headers. Disable caching for `/api/*` because responses are authenticated and may contain PHI. Same-origin browser calls need no cross-origin allow-origin response; omit Lambda `ALLOWED_ORIGIN` and remove API Gateway cross-origin CORS headers.
- **Separate API custom domain:** keep the frontend at `https://outship.me` and create a Regional API Gateway custom domain such as `api.outship.me`, map the existing API stage, and point DNS to the API Gateway Regional target. The API Gateway Regional certificate must be in `eu-west-1`. If CloudFront is also in the path, its viewer certificate for `outship.me` must be in `us-east-1`; configure the `/api/*` behavior to forward Authorization/query strings and disable caching. Allow only the actual frontend origin in Lambda and API Gateway CORS.

For either option, enforce TLS 1.2+ at the custom domain/CloudFront layer, not through `x-amazon-apigateway-security-policy` in the REST Swagger file. Confirm Route 53/registrar records, certificate names/validation, API mapping stage/base path, CloudFront origin path/behavior, and `https://outship.me/api/...` end-to-end before switching production traffic. A custom domain, certificate, DNS record, and CloudFront distribution are not created by API Gateway Swagger import.

---

## 10. End-to-end testing

Use synthetic accounts: one patient, two doctors (one assigned and one unassigned), one staff user, one admin. Each account must belong to exactly one Cognito group.

### 10.1 Authentication tests

| Test | Request | Expected |
|---|---|---|
| No token | GET `/api/appointments` | 401 |
| Malformed token | GET with garbage token | 401 |
| Expired token | GET with expired token | 401 |
| Valid patient | GET `/api/patients/me` | 200, own profile only |

### 10.2 Authorization / IDOR tests

| Test | Caller | Attempt | Expected |
|---|---|---|---|
| IDOR patient | Patient A | GET Patient B profile/notes/files | 403 or 404 |
| Unassigned doctor | Doctor B | GET Doctor A's patient's notes | 403 or 404 |
| Staff clinical access | Staff | GET visit notes | 403 |
| Patient write note | Patient | POST visit note | 403 |
| Doctor assignment mutation | Doctor | POST assignment | 403 |
| Admin clinical notes | Admin | GET note body | 403 by default |
| Admin audit | Admin | GET `/api/audit?day=YYYY-MM-DD` | 200 |

### 10.3 Functional tests

- Self-register a synthetic patient through Cognito; verify the Post Confirmation trigger runs only for `PostConfirmation_ConfirmSignUp`, assigns the user to the `patient` group, and creates exactly one `securecare-patients` row keyed by the user's Cognito `sub`.
- Verify that a self-registered user cannot obtain `doctor` or `admin` group claims by supplying role-like attributes, changing request payloads, or replaying sign-up flows. Confirm privileged groups are only assigned through the protected admin provisioning workflow.
- Call `GET /api/patients/me` immediately after sign-up; verify the baseline profile is returned. Delete only the synthetic test profile row in a controlled test, call again, and verify conditional lazy auto-provisioning creates it instead of returning 404.
- Call `GET /api/clinicians` as patient, doctor, staff, and admin; verify `items` contains active doctor Cognito `sub` values as `clinician_id`, display names, and email addresses, and that Cognito pagination is followed.
- Create assignment as admin; query by doctor and by patient using `ByPatient`.
- As a patient with no pre-existing assignment, select a valid `clinician_id` from `GET /api/clinicians` and book an appointment. Verify `201 Created`, appointment persistence, and creation/upsert of the matching `(clinician_id, patient_id)` assignment in the same DynamoDB transaction.
- Call `GET /api/appointments`; verify each applicable item includes raw `patient_id`/`clinician_id` plus hydrated `patient_name`/`clinician_name`. Call `GET /api/assignments` and verify the same hydration contract.
- Verify empty appointment/assignment queries return `200` with `{"items":[],"nextToken":null}`.
- Create appointment; verify item has `appointment_id`, `patient_id`, `clinician_id`, `startsAt`, `day`, `visitType`, `status`, `createdBy`, `createdAt`.
- Query appointments by `ByPatient`, `ByDoctor`, and `ByDay`.
- Attempt same doctor/time booking twice; second request must return 409.
- Create visit note as assigned doctor; query `securecare-visit-notes` by `patient_id`; verify newest-first ordering by `note_id`.
- Try staff read on visit notes; expect 403 and DENIED audit event.
- Request upload URL; verify object remains untrusted/PENDING_SCAN and cannot be downloaded.
- Mark file CLEAN only through trusted scan workflow; then test download URL.
- Export own patient data; confirm no other patient's items appear.
- Submit an export request and an erasure request; verify each creates an item in `securecare-data-requests` with the correct `patient_id`, `request_id`, `request_type`, `status`, and UTC `requested_at`.
- Call `GET /api/requests/{request_id}` as the owning patient; expect 200 and only that patient's request details.
- Call `GET /api/requests/{request_id}` as a different patient; expect 403 (or the documented non-disclosing 404 policy) and verify no request attributes or export URL are leaked. This is the required IDOR test.
- Call `GET /api/requests/{request_id}` as doctor and staff; expect 403. Call as admin; expect 200 only through the authorized compliance-oversight path.
- Verify export/erase submission responses include both `request_id` and `status`; expect 200 for synchronous demo execution or 202 only when the SQS-based asynchronous workflow is actually enabled.
- Erasure: submit only for a synthetic patient; verify a `PENDING_APPROVAL` tracking record and HTTP 200, and verify no patient tables or S3 objects are deleted. Approve/execute endpoints must remain fail-closed until the dual-control workflow is approved and implemented; audit records remain append-only.
- Audit: query `ByDay` using `day`; verify `event_id` sort order and `expiresAt` is a Number.

### 10.4 Test with curl

Use the live stage invoke URL from API Gateway, or the custom domain only after its mapping/CloudFront route is active. API routes already include `/api`.

```bash
API_INVOKE_URL="<API_INVOKE_URL>"  # e.g. https://<API_ID>.execute-api.eu-west-1.amazonaws.com/<API_STAGE>
# If a separate API custom domain is configured, e.g.:
# API_INVOKE_URL="https://api.outship.me"
ID_TOKEN="PASTE_SYNTHETIC_COGNITO_ID_TOKEN"

curl -i "$API_INVOKE_URL/api/patients/me" -H "Authorization: $ID_TOKEN"
curl -i "$API_INVOKE_URL/api/appointments?limit=2" -H "Authorization: $ID_TOKEN"
curl -i "$API_INVOKE_URL/api/clinicians" -H "Authorization: $ID_TOKEN"
curl -i "$API_INVOKE_URL/api/audit?day=2026-11-24&limit=2" -H "Authorization: $ID_TOKEN"
```

For pagination, copy a non-null `nextToken` from `appointments`, `assignments`, `visit-notes`, `files`, or `audit` and call the same endpoint with `&nextToken=<URL_ENCODED_TOKEN>`. Confirm the next page advances and a modified token is rejected. Confirm only those five Lambda roles can read the cursor signing secret.

**Invoke permission check:** use a valid Cognito ID token on an integrated method. `500 Invalid permissions on Lambda function` means Gateway cannot invoke the Lambda; verify its resource-based `lambda:InvokeFunction` permission, exact API/stage/method/path `SourceArn`, Region, function target, and redeployment. A correctly invoked handler returns its own proxy 2xx/4xx response. Never paste real tokens into tickets, screenshots, chat, or source control.

## 11. Troubleshooting

| Symptom | Likely cause | Fix |
|---|---|---|
| 403 `Missing Authentication Token` | Wrong path/stage or API not deployed | Verify invoke URL includes `/dev` and exact resource path; deploy API |
| 401 with valid-looking token | Wrong token type, expired token, wrong pool/Region, or unsupported Authorization header normalization | Test authorizer with ID token; verify User Pool/token source; middleware accepts raw JWT and `Bearer <JWT>` |
| 403 from Lambda | Application role/ownership/assignment check denied | Inspect safe audit metadata and test account group/assignment |
| 500 `Invalid permissions on Lambda function` | Missing/wrong Lambda invoke permission, target Region/function, source ARN, or stale stage | Add scoped `lambda:InvokeFunction` for `apigateway.amazonaws.com`; verify `<API_ID>/<API_STAGE>/<METHOD>/<PATH>` and redeploy; see section 8.6.1 |
| 500 internal error | Lambda exception or missing env var | CloudWatch function log group; never enable PHI data tracing |
| 502 from API Gateway | Proxy integration off or Lambda response shape invalid | Turn Lambda proxy integration ON; return statusCode/headers/body |
| `No module named handlers` | ZIP has extra parent folder or package layout is wrong | `api-clean.zip` root must contain only `common/`, `handlers/`, `services/`, and `models/`; do not bundle an enclosing source folder |
| `AccessDeniedException dynamodb:Query` | Missing table or index ARN | Add exact required action to exact table/index ARN after review |
| `ValidationException: key does not exist` | Code uses old PK name | Use `patient_id`, `clinician_id`, `appointment_id`, `note_id`, `event_id` exactly as live table keys |
| Query returns no results from GSI | Index key attribute omitted or wrong GSI name/key schema | Write all index attributes; verify index ACTIVE and exact key names |
| Audit write fails | Wrong key names/type or no PutItem permission | Use `patient_id`, `event_id`, `day`, `expiresAt` Number; conditional PutItem |
| Audit TTL not expiring | TTL disabled or expiresAt String | Enable TTL attribute `expiresAt`; write Unix epoch seconds Number |
| File download URL returns 403 | File not CLEAN, wrong bucket/prefix, signer lacks S3 permission | Check status and exact S3 object ARN; never bypass clean-state check |
| API changes not visible | Stage not redeployed | Deploy API to `dev` again |
| Cognito signup succeeds but patient group/profile is missing | Trigger not attached, wrong trigger source filter, or trigger execution role/permission failure | Verify Post Confirmation trigger is `securecare-cognito-sync`, `PostConfirmation_ConfirmSignUp` only, Lambda invoke permission, CloudWatch logs, and IAM actions |
| Appointment exists without assignment | Booking writes were not transactional | Use one `TransactWriteItems` operation for appointment creation and assignment upsert; align IAM permissions |
| Clinician names are blank | Cognito lookup/pagination or `AdminGetUser` permission failure | Verify `ListUsersInGroup`, `AdminGetUser`, and user `sub`/name/email attributes |
| Cross-user cache response | Caching enabled without identity-aware cache key | Disable cache for PHI routes |

---

## 12. Remaining account-specific verification gates before production

The following values remain unverified or require an explicit owner decision. The production frontend origin `https://outship.me` is owner-supplied; callback path, live deployment identifiers, and AWS console settings must not be guessed:

| Item | Current status | What blocks it |
|---|---|---|
| Cognito App Client type and OAuth/authentication flows | Not provided | Verify before configuring REST API authorizer and frontend login |
| Cognito callback and sign-out URLs | Local URLs defined; production origin `https://outship.me` supplied but callback route pending | Confirm exact callback route/sign-out origin, then add them to the existing App Client |
| KMS key policy | Screenshot not provided | Review principals and service grants before granting S3/Lambda use |
| S3 Block Public Access and versioning | Not provided | Verify each bucket's live properties |
| DynamoDB exact live GSIs | User says previously supplied; original screenshot did not show all index key schemas | Verify Indexes tab for each table before deploying code/policies |
| DynamoDB encryption setting | Described as already known, but exact setting not restated | Confirm whether tables use this CMK, AWS owned key, or AWS managed key |
| CloudWatch log retention and existing groups | Not provided | Choose retention and create groups |
| Existing IAM roles/policies | Not provided | Inspect IAM before creating duplicate roles |
| API Gateway ID/type/stage | Owner reports existing Regional REST API is imported and deployed; IDs were not supplied | Paste live `<API_ID>`, `<API_STAGE>`, `<API_INVOKE_URL>` and verify deployed methods/integrations/authorizer |
| API Gateway CloudWatch role | Not provided | Create/verify account-level API Gateway logging role |
| Environment | Not provided | Decide development-only vs separate production |
| Audit retention and TTL activation | TTL currently OFF; duration not confirmed | Approve retention before enabling `expiresAt` TTL |
| Erasure approval workflow | Tracking persistence provisioned through `securecare-data-requests`; approval authority/process still requires policy confirmation | Define who requests, approves, executes, and records erasure; the table does not itself authorize deletion |
| Privacy request tracking | `securecare-data-requests` and `GET /api/requests/{request_id}` provisioned in this guide | Verify table keys/optional `ByStatus` GSI, IAM policies, Lambda environment variables, API method, and IDOR tests |
| Export formats | Not provided | Current guide assumes JSON only initially |
| API throttling | Not provided | Existing guide baseline is 25 RPS / 50 burst for development; confirm or change |
| Malware scanning | Not created | File downloads must remain disabled until scanner workflow is built |

### Do not proceed past these gates

- Do not deploy file download functionality while malware scanning is absent.
- Do not enable audit TTL until retention is approved and `expiresAt` is correctly populated.
- Do not create duplicate IAM roles, log groups, API Gateway APIs, or S3 buckets until their existence is checked.
- Use the supplied `https://outship.me` as the production frontend origin; use `https://app.outship.me` only if that is the actual browser origin. Confirm callback path and CloudFront/API topology before applying redirects/CORS.
- Do not use the supplied KMS key in new bucket policies or grants until its key policy is reviewed.
- Verify `securecare-data-requests` exists with PK `patient_id` and SK `request_id`; verify `ByStatus` only if created. Confirm the tracking endpoint is deployed and passes patient ownership/IDOR tests.

---

## 13. Production hardening before real data

- Use synthetic data until threat modeling, penetration testing, privacy/legal review, and incident response procedures are complete.
- Add WAF managed rules and rate-based rules to the API stage or CloudFront edge, depending on the final front-door design.
- Require MFA and restrict Cognito group membership changes to trusted administrators.
- Use CloudTrail, CloudWatch alarms, and alerting for denied access, unusual export volume, erase operations, and repeated 4XX/5XX.
- Do not log PHI, tokens, note bodies, or raw request bodies.
- Use S3 malware scanning and quarantine before marking a file CLEAN. The scanning workload is a service, not a fifth application role.
- Review KMS key policy, rotation, S3 bucket policy, TLS, and backups.
- Test backup restore and document RPO/RTO.
- Use pagination for every DynamoDB Query; do not use Scan for normal API access.
- Use an asynchronous SQS/Step Functions workflow for large exports/erasures. A 900-second Lambda timeout is not a guarantee that a large deletion will finish safely.
- Implement idempotency keys for appointment creation, upload URL issuance, and erasure requests.
- Keep an approval/retention workflow for audit records; do not erase audit records as a side effect of patient erasure without compliance approval.

---

## 14. Console completion checklist

- [ ] Region/account recorded; no duplicate environment.
- [ ] Seven DynamoDB tables match section 1.1, including `securecare-data-requests` with PK `patient_id` and SK `request_id`.
- [ ] Optional `ByStatus` GSI on `securecare-data-requests` verified as `ACTIVE` if created.
- [ ] Existing PK/SK preserved for assignments, visit-notes, and audit.
- [ ] GSIs have exact key names and are `ACTIVE`.
- [ ] Audit TTL remains OFF until retention is approved; if approved/enabled, `expiresAt` is a Number containing Unix epoch seconds.
- [ ] Cognito groups are exactly `patient`, `doctor`, `staff`, `admin`; self-registration is patient-only through the Post Confirmation trigger; privileged roles are admin-provisioned.
- [ ] S3 buckets private; unscanned files cannot be downloaded.
- [ ] Ten CloudWatch log groups created (nine Lambda + API access), including `/aws/lambda/securecare-cognito-sync`.
- [ ] Nine Lambda execution roles created with individual least-privilege policies, including `securecare-cognito-sync-role`.
- [ ] Nine Lambda functions created with correct handler/runtime/role/env vars; Cognito trigger is Post Confirmation only.
- [ ] Each Lambda validates Cognito role and object ownership.
- [ ] Existing `securecare-api` verified as a Regional REST API and deployed; live API ID, stage, and invoke URL recorded.
- [ ] Cognito authorizer attached to every method.
- [ ] Request validator and models attached.
- [ ] Resource/method matrix built exactly as section 8.5/8.6 (22 methods), including `GET /api/requests/{request_id}` and `GET /api/clinicians`.
- [ ] Export and erasure submissions persist request records and return `request_id` plus `status`.
- [ ] `GET /api/requests/{request_id}` passes owning-patient, cross-patient IDOR, doctor/staff denial, and admin oversight tests.
- [ ] Lambda proxy integration enabled on all 22 methods; each invoke permission is scoped to API/stage/method/resource and every integration is redeployed.
- [ ] CORS is exact for `https://outship.me` or the selected app origin, or disabled for same-origin CloudFront; TLS 1.2+ is enforced on the custom domain/CloudFront, not via Swagger import.
- [ ] Gateway 4XX/5XX responses standardized.
- [ ] Existing intended stage redeployed after Lambda wiring; access logs on; data tracing off; cache off; 25 RPS / 50 burst development throttling verified or explicitly approved alternative recorded.
- [ ] 401/403/IDOR/staff-notes/booking collision/transactional assignment upsert/clinician directory/hydration/self-registration escalation/file quarantine/export/erase/audit tests passed.
- [ ] Screenshots and exported OpenAPI saved under `docs/evidence/api/`.
- [ ] Console changes copied into IaC (Terraform/CDK) before treating the setup as reproducible.

---

## 15. AWS official documentation

- [API Gateway Cognito user-pool authorizer](https://docs.aws.amazon.com/apigateway/latest/developerguide/apigateway-enable-cognito-user-pool.html)
- [API Gateway REST API methods](https://docs.aws.amazon.com/apigateway/latest/developerguide/how-to-method-settings.html)
- [API Gateway Regional custom domains](https://docs.aws.amazon.com/apigateway/latest/developerguide/apigateway-regional-api-custom-domain-create.html)
- [Lambda resource-based permissions](https://docs.aws.amazon.com/lambda/latest/dg/access-control-resource-based.html)
- [CloudFront certificate requirements](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/cnames-and-https-requirements.html)
- [Lambda execution roles](https://docs.aws.amazon.com/lambda/latest/dg/lambda-intro-execution-role.html)
- [DynamoDB IAM policies](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/using-identity-based-policies.html)
- [DynamoDB Global Secondary Indexes](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/GSI.html)
- [Managing DynamoDB GSIs](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/GSI.OnlineOps.html)

---

## 16. Scope notes and finalized v5 baseline

**Finalized v5 deployment contract:** 9 Lambda functions, 9 individual execution roles, 10 CloudWatch log groups (9 Lambda + 1 API access), 7 DynamoDB tables, 22 API Gateway business methods, and the imported OPTIONS preflight resources. Cognito sync is the ninth Lambda and is not an API Gateway integration. The owner reports `securecare-api` is imported/deployed and supplies `outship.me`; live API identifiers, Lambda existence, invoke permissions, certificates, domain mappings, DNS, and CloudFront behaviors still require console verification.

1. **This is a Console deployment guide and backend contract, not the Lambda source-code package.** The handlers named here must be implemented and tested in the repository before upload. Do not mistake function creation for a working backend.
2. **The supplied DBML and actual AWS table must agree.** In particular, check `securecare-patients` PK (`patient_id`) and `securecare-appointments` PK (`appointment_id`) against the live console. If the live table uses `patientId` or `appointmentId`, keep the live key and adapt the code; DynamoDB cannot rename a base-table key in place.
3. **GSI names/keys must be verified.** Existing GSI key schemas cannot be modified in place. Replacing an index requires deleting/recreating that GSI and allowing it to backfill; it does not require deleting the base table.
4. **`securecare-audit` SYSTEM partition:** the literal `SYSTEM` does not reference a patient. Therefore do not define a relational foreign key from every audit `patient_id` to `securecare-patients.patient_id` as a mandatory database constraint.
5. **Doctor's patient list:** `securecare-assignments` is the relationship table. `clinician_id` is the doctor identity; `patient_id` is the patient identity. A doctor access check must query this table, not trust a request parameter.
6. **Admin and PHI:** admin does not automatically receive visit-note access. If business governance requires break-glass access, implement a separate audited approval flow, not a blanket IAM permission.
7. **Erasure and retention:** current `POST /api/erase` persists an `ERASURE` item as `PENDING_APPROVAL` and returns 200. `services/erasure_service.py` blocks approve/execute; no patient data is deleted. Use 202 only when a real asynchronous worker accepts the request. Tracking is not approval. Keep `securecare-audit` append-only. Implement and approve a dual-control workflow and retention policy before any destructive worker.
8. **Privacy request tracking:** create/verify `securecare-data-requests` with PK `patient_id`, SK `request_id`, and the attributes documented in section 1.3. The `ByStatus` GSI is optional/recommended and must not be assumed present. `securecare-export-role` and `securecare-erase-role` receive narrowly scoped read/write permissions on the table; `securecare-export` and `securecare-erase` receive `REQUESTS_TABLE=securecare-data-requests`. The `GET /api/requests/{request_id}` method must enforce patient ownership and admin-only compliance oversight; doctors and staff receive 403. The tracking table and endpoint are provisioned for persistence/status lookup, while SQS-based asynchronous approval/processing remains the next production scaling step.
9. **No scanner role:** only four human application roles exist. A malware scanning service may run under its own AWS task execution role if/when implemented; it is not a Cognito group and not an application role.


