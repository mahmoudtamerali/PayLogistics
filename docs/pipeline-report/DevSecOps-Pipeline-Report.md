# DevSecOps Pipeline: Architecture, Controls, and Live Test Evidence

**Repository:** `mahmoudtamerali/PayLogistics`

**Author:** Amr Khaled Ahmed (Amr-Khaled-Ahmed)

**Evidence snapshot:** 2026-12-04

**Scope:** Six active GitHub Actions workflows, security tooling, AWS OIDC deployment paths, image policy, and live validation.
**Infrastructure boundary:** Terraform provisioning remains independent feature work under `infra/`. The deployment workflows do not run Terraform plans or applies. Checkov scans `infra/` in report-only mode; `infra/scripts/image_gate.py` is a CI utility used by container workflows.

This report distinguishes workflow behavior from repository merge policy. A failed
job proves that a gate returned a failure; it does not prove that GitHub prevents a
merge. In the evidence period, PR #6 had failed checks but remained mergeable because
the repository had no branch protection rule or ruleset requiring those checks.
Production data and resources were not used for negative tests.

## 1. Executive Summary, Idea, and Secure SDLC Integration

The reusable security workflow checks secrets, source, dependencies, the deployed
API, and Terraform visibility. Container PRs run a separate image gate without AWS
credentials. Frontend, Lambda, and scanner publication wait for scan and production
review before requesting OIDC credentials.

The intended delivery sequence is:

1. **Commit/PR:** run Gitleaks, Semgrep, Trivy, and applicable image builds.
2. **Security gate:** stop downstream jobs on blocking findings; Checkov remains
   visible but does not gate application delivery.
3. **Human review:** hold AWS writes behind the `production` environment.
4. **OIDC deployment:** assume the configured `eu-west-1` role for S3, Lambda, or
   ECR; sign the scanner digest.
5. **Maintenance:** rebuild the scanner weekly to refresh baked ClamAV signatures.

This is a CI/CD security boundary, not a Terraform delivery pipeline. T12 (baseline
infrastructure), T22 (modules), T23 (ECR infrastructure), and T31 (tagged demo
stack) remain separate infrastructure feature work. Checkov runs against `infra/`
with `--soft-fail`; it does not authorize or perform infrastructure changes. The
image-gate helper is the deliberate exception to that folder boundary: it is Python
code in `infra/scripts/`, called by the image workflows, and does not provision
infrastructure.

## 2. System Analysis and Engineering Requirements

### Functional requirements

| ID | Requirement | Implementation evidence |
|---|---|---|
| FR-01 | Detect credentials accidentally introduced in changed source. | Gitleaks action in `security-scan.yml`; isolated canary in `planted-secret-demo.yml`. |
| FR-02 | Fail a source scan on high-confidence static-analysis findings. | Semgrep `p/default`, `--severity ERROR --error`. |
| FR-03 | Fail source dependency/configuration scans on actionable HIGH/CRITICAL findings. | Trivy filesystem scan with `--ignore-unfixed` and exit code 1. |
| FR-04 | Scan a deployed API baseline and retain machine-readable review evidence. | Containerized ZAP baseline; HTML report artifact configured for seven-day retention. |
| FR-05 | Build and assess service images without granting the PR job AWS access. | `image-gate.yml` matrix plus `image_gate.py`; reports are uploaded after each matrix job. |
| FR-06 | Require an approval stage before AWS deployment credentials are requested. | `production` environment, approval job, and `needs: [scan, approval]` on deployment jobs. |
| FR-07 | Deploy frontend and API artifacts to their intended AWS services. | S3/CloudFront workflow and Lambda ZIP/update workflow. |
| FR-08 | Rebuild, scan, publish, and sign the scanner image by digest. | Weekly/manual scanner workflow, ECR push, keyless Cosign signing. |

### Non-functional requirements

| ID | Requirement | Assessment |
|---|---|---|
| NFR-01 | Do not store long-lived AWS access keys in the repository. | Workflows use OIDC and role ARNs held as GitHub variables. |
| NFR-02 | Grant only the GitHub token permissions each job needs. | Most jobs use `contents: read`; AWS-writing jobs receive `id-token: write`. |
| NFR-03 | Do not turn scanner errors into clean results. | Source gates use failing exit behavior; `image_gate.py` distinguishes pass, block, and scan error. |
| NFR-04 | Bound runner time and isolate generated data. | Job timeouts are defined; temporary files are kept on hosted runners. |
| NFR-05 | Keep evidence attributable to a run and revision. | GitHub run IDs, commit references, artifacts, and image digests are available. |
| NFR-06 | Use synthetic data for demonstrations and avoid logging secrets. | Canary is random, runner-local, read-only to the scanner, redacted, and not uploaded. |

### Trust boundaries and data flow

GitHub-hosted runners execute workflow code and untrusted PR content. Source and
image PR jobs have read-only repository permissions and no AWS role. After scan and
environment review, a deploy job requests a GitHub OIDC token; AWS STS evaluates
the role trust relationship and returns temporary credentials. Those credentials
are used for S3/CloudFront, Lambda updates, or ECR publication. Cosign separately
uses the runner identity to obtain a signing certificate. Terraform is read by
Checkov only; it is not planned or applied.

Residual trust concerns: AWS trust policies were not inspected, administrators can
bypass the environment, self-review prevention is disabled, and `main` does not
require status checks.

## 3. End-to-End Architecture and Workflow Orchestration

```mermaid
flowchart LR
  PR["Pull request"] --> SCAN["Reusable security-scan"]
  PUSH["Main push / manual scan"] --> SCAN
  SCAN --> GATES["Gitleaks · Semgrep · Trivy · ZAP · Checkov report"]
  PR --> IMG["image-gate: records + scanner"]
  IMG --> REPORT["image-gate artifacts"]
  SCAN --> APPROVAL["production environment review"]
  APPROVAL --> FRONT["deploy-frontend: S3 + CloudFront"]
  APPROVAL --> LAMBDA["deploy-lambdas: ZIP + updates"]
  SCHEDULE["Weekly/manual rebuild"] --> SCAN
  APPROVAL --> BUILD["Fresh scanner image build"]
  BUILD --> POLICY["image_gate.py / Trivy"]
  POLICY --> ECR["Push tags to ECR"]
  ECR --> SIGN["Cosign keyless signature by digest"]
  SIGN --> ARTIFACT["Image gate report artifact"]
  INFRA["Terraform feature work"] -. "Checkov report-only; no plan/apply" .-> GATES
```

```mermaid
sequenceDiagram
  participant J as GitHub deploy job
  participant O as GitHub OIDC
  participant S as AWS STS
  participant R as Scoped AWS role
  participant T as Target AWS service
  participant F as Sigstore Fulcio/Rekor
  J->>O: Request JWT with id-token: write
  O-->>J: JWT with sts.amazonaws.com audience
  J->>S: AssumeRoleWithWebIdentity
  S->>R: Evaluate configured trust policy
  R-->>J: Temporary credentials if trust conditions match
  J->>T: S3, Lambda, or ECR operation
  J->>F: Request certificate and sign image@sha256 digest
  F-->>J: Keyless signature and transparency evidence
```

### Workflow inventory

| Workflow | Triggers and paths | Jobs, purpose, and timeout |
|---|---|---|
| `security-scan.yml` | Push/PR to `main`, manual, `workflow_call`; no path filter. | One 25-minute job: Gitleaks, Semgrep, Trivy, conditional ZAP, report-only Checkov, artifact upload. |
| `deploy-frontend.yml` | `main` push for `frontend/**` or this workflow; manual. | `scan` → `approval` → `deploy` (15 minutes); S3 mirror and CloudFront invalidation. |
| `deploy-lambdas.yml` | `main` push for `api/**`; manual. | `scan` → `approval` → `deploy` (15 minutes); ZIP build and ten configured Lambda updates. |
| `image-gate.yml` | PR changes to records, scanner, helper, or accept-list path; manual. | Records/scanner matrix, 45 minutes, `fail-fast: false`; no AWS role. |
| `scanner-weekly-rebuild.yml` | Mondays 05:00 UTC; manual. | `scan` → `approval` → `rebuild` (45 minutes); image gate, ECR push, Cosign. |
| `planted-secret-demo.yml` | PR changing this workflow; manual. | Reusable `scan` → 10-minute canary job; no AWS role. |

Six workflows are active; the disabled `ci-gate-verification` entry is historical.
No production workflow defines a `concurrency` group. None runs Terraform
`fmt`, `validate`, `plan`, or `apply`.

Non-PR scans require `ZAP_TARGET_URL`; PR scans may skip ZAP without it. Upload uses
`always()` and errors if the report is missing. `-I` ignores warnings, not failures;
the run had zero FAIL findings.

## 4. IAM Governance, OIDC Federation, and Least Privilege

| Workflow | GitHub variable / role | Intended AWS target | Evidence and limitation |
|---|---|---|---|
| Frontend | `AWS_FRONTEND_ROLE_ARN` / `SecureCare-Frontend-Deploy-Policy` | S3 bucket `paylogistics-web-project-2026`; CloudFront distribution `EU8I1IJY0Z7V8`. | Run 46947128217 assumed a role through OIDC, synced S3, and requested invalidation. IAM policy JSON was not inspected. |
| Lambda | `AWS_LAMBDA_DEPLOY_ROLE_ARN` / `SecureCare-Lambda-Deploy-And-Update-Role` | Ten functions in `eu-west-1`, as enumerated by the current workflow. | Run 46436920866 built the ZIP and logged seven function updates at commit `2224d78`. The current workflow adds three further targets; this historical run does not prove they were updated. IAM resource-level scope was not independently inspected. |
| Scanner publication | `AWS_BACKEND_ROLE_ARN` / `SecureCare-Backend-Infra-Role` | ECR repository `securecare-scanner` in `eu-west-1`. | Run 45209323746 pushed tags and signed a digest. The exact role policy and trust conditions remain unverified. |

Role ARNs are variables, not credentials. Deploy jobs use `contents: read` and
`id-token: write`; scan and approval jobs reduce permissions to `contents: read`.
The source scan, image gate, and canary use read-only permissions.

The scanner workflow decodes selected OIDC claims with `base64` and `jq`, never the
token. Run 45209323746 showed the GitHub issuer, `sts.amazonaws.com` audience,
repository, main ref, and `environment: null`; `sub` was repository/ref scoped.
The AWS trust policy was not inspected, so enforcement of those claims remains
unverified.

The `production` environment has required reviewers (`Amr-Khaled-Ahmed` and
`mahmoudtamerali`); run 47157247283 is waiting for review. The configuration
variable is true, but administrators can bypass and self-review prevention is
disabled. This is not an unbypassable two-person control.

### Admin PR review and production environment approval procedure

PR review and environment approval are separate controls. Reviewers first inspect
the proposed diff, scan results, affected deployment paths, and rollback plan on the
pull request. The repository currently has no required-check branch rule, so a red
check is visible evidence, not an enforced merge block; PR #6 remained API-reported
as mergeable despite its three failing synthetic probes.

For an authorized release, the operator then:

1. Confirms the workflow run is for the intended `main` revision and that the
   reusable security scan succeeded.
2. Checks that the `approval` job is waiting on the `production` environment.
   GitHub holds that job before its steps execute, and the downstream deployment
   job depends on both `scan` and `approval`.
3. Opens **Review pending deployments**, verifies `production` and the eligible
   reviewers, and checks the requested change and run context. Screenshot 23 records
   this dialog with its approval box unchecked; no approval was submitted.
4. After a designated reviewer approves, the approval job checks
   `PRODUCTION_APPROVAL_CONFIGURED=true` and emits its confirmation. This guard
   does not itself grant AWS access.
5. Only the dependent deploy/rebuild job requests `id-token: write`, assumes its
   scoped AWS role through STS, and performs the target operation. A rejected
   review or failed scan prevents that job from reaching OIDC configuration.

Run 47157247283 remained waiting at the review boundary during evidence capture.
No approval was submitted and no deployment was started from that run.

The branch-protection endpoint returned 404 and rulesets were empty. Red checks do
not establish merge protection; require checks in policy and repeat the PR test.

## 5. Pipeline Threat Model (STRIDE) and Secure-Coding Checklist

| STRIDE | Threat scenario | Existing mitigation | Residual risk |
|---|---|---|---|
| Spoofing | Untrusted job impersonates a deployer. | OIDC and separate scan/approval jobs. | AWS `aud`/`sub` policy not inspected. |
| Tampering | Unchecked source or image reaches AWS. | Scan dependencies, image policy, review, digest signing. | No required checks on `main`; no consumer signature verification. |
| Repudiation | Deployment cannot be tied to a revision. | Run IDs, commit refs, ECR digest, transparency record. | No durable external audit export. |
| Information disclosure | Token or secret leaks into logs/artifacts. | Redaction, temporary canary, selected claim logging. | Review diagnostic output and artifacts. |
| Denial of service | Stalled scans delay delivery. | Job timeouts and explicit exit behavior. | No concurrency limits; manual runs can overlap. |
| Elevation of privilege | PR job gets production access. | Read-only PR jobs; OIDC reserved for deploy jobs. | Recheck inherited permissions after edits. |

### Workflow hardening checklist

- Keep OIDC out of scan jobs; use `set -euo pipefail` for compound shell steps.
- Keep generated files in `$RUNNER_TEMP`; do not upload canary inputs or logs.
- Keep credentials out of source, artifacts, command output, and workflow inputs.
- Preserve scanner exit codes and distinguish policy findings from tool errors.
- Review action updates: workflow references use major tags, not immutable SHAs.
- Verify signed images at consumption; signing alone does not enforce verification.
- Configure merge rules independently; failed checks are not mandatory on `main`.
- Keep Terraform outside deployment; Checkov is report-only.

## 6. Algorithms, Detection Methods, and Cryptographic Techniques

**Gitleaks** uses regular-expression rules and entropy checks. The workflow requests
`fetch-depth: 0`; no repository config file is present, so defaults apply. The main
run used `--redact`, scanned one commit, and found no leaks. Its `--log-opts=-1`
means this run is not proof that every historical commit was rescanned.

**Semgrep** runs `p/default` with metrics off and blocks ERROR findings. Its parser
matches rule patterns and data-flow constraints against supported languages. The
temporary benign marker produced one blocking finding and exit 1; the latest main
scan succeeded.

**Trivy filesystem scanning** runs `fs .` for CRITICAL/HIGH with `--ignore-unfixed`
and exit code 1. Fixable findings block; excluded unfixed issues are not
remediations. The main scan passed.

**Trivy image policy and `image_gate.py`** classify HIGH/CRITICAL JSON findings by
fixed-version availability. Fixable items block unless an unexpired accept entry
includes ID, date, and reason. Unfixable findings remain reported but do not block.
Exit codes are 0 pass, 1 policy block, and 2 scan/report error. No accept file was
present. The latest manual run found six fixable HIGH and 114 unfixable scanner
findings (three CRITICAL); records had zero fixable and 47 unfixable findings.

**OWASP ZAP baseline** runs `zap-baseline.py -m 5 -I`: a bounded spider and passive
checks, not an active scan. `-I` ignores warnings, not failures. It reported 0 FAIL,
2 WARN, 66 PASS; root and `/dev` returned 403, limiting coverage. Warnings were
missing HSTS and non-storable content.

**Checkov** scans `infra/` with Terraform framework and `--soft-fail`. It reported
311 pass, 59 fail, and 0 skipped. Findings do not block application delivery; this
is not Terraform validation, a plan, or an apply.

**Cosign keyless signing** signs `registry/repository@sha256:digest`, not `latest`.
The runner uses OIDC for a short-lived certificate and transparency record. The
workflow pushes date and `latest` tags, resolves the digest, then signs it. No
consumer-side `cosign verify` gate was found.

## 7. Implementation and Code Walkthrough

### Reusable scan and downstream dependency

Deployment workflows call `security-scan.yml` with `workflow_call`. The approval job
depends on the scan, and deploy depends on both, so a failed scan or unapproved
environment holds AWS writes.

### Fail-closed configuration guard

The approval job checks the repository variable before its informational confirmation
step:

```bash
if [ "$APPROVAL_CONFIGURED" != "true" ]; then
  echo "Configure the production environment reviewer and set PRODUCTION_APPROVAL_CONFIGURED=true." >&2
  exit 1
fi
```

The test set the value to `false`; the guard printed its setup message and exited 1.
The test job had no OIDC permission or AWS credentials. GitHub's environment
review precedes the production job; the variable check does not replace that rule.

### OIDC claim inspection and Lambda packaging

The scanner workflow requests a token for STS, decodes its payload, and prints only
`iss`, `sub`, `aud`, `repository`, `ref`, and `environment`. The token is not
printed; AWS role configuration occurs in a later step.

The Lambda job installs Python 3.12 dependencies for
`manylinux2014_x86_64`, copies handlers, removes bytecode/cache/tests, and creates a
ZIP. Run 46436920866 produced a 77 KB package and logged seven function updates at
commit `2224d78`; the current workflow enumerates ten targets. ZIP timestamps and
entry ordering are not normalized, so bit-for-bit reproducibility is not
established.

### Image gate and canary isolation

The image workflow builds both services for `linux/amd64`, invokes `image_gate.py`,
and uploads reports even on failure. The helper's return code controls the job;
Trivy failure is distinct from a pass.

The canary creates 32 random bytes as hex in a mode-0700 directory and mode-0600
file under `$RUNNER_TEMP`. Gitleaks scans a read-only mount with `--redact
--exit-code 23`; the shell requires exactly 23, then prints a safe confirmation.
Neither value nor scan output is uploaded.

## 8. Secret Management and Rotation Plan

Repository variables hold role ARNs, region, resource identifiers, `ZAP_TARGET_URL`,
and `PRODUCTION_APPROVAL_CONFIGURED`. They are configuration, not AWS credentials.
AWS authentication uses OIDC; no static AWS key is declared in the workflows.

The records-service token is in AWS Secrets Manager, not GitHub. The
[rotation runbook](../secret-rotation.md) writes a new value, temporarily accepts
both `AWSCURRENT` and `AWSPREVIOUS`, verifies and switches callers, then retires the
old value. Do not inject `AWSPREVIOUS` before it exists. Record the date and result,
never token values. Automatic rotation is not implemented.

Grant `id-token: write` only where needed and review new artifacts before upload.
ZAP explicitly retains seven days. Image-gate uploads do not set `retention-days`;
repository defaults apply.

## 9. Testing Methodology, Results, and Evidence

### Test case specification and execution matrix

| ID | Objective / target gate | Preconditions | Input or trigger | Expected result | Actual result | Status | Screenshot |
|---|---|---|---|---|---|---|---|
| TC-01 | Gitleaks canary. | Manual run; runner temp. | `planted-secret-demo.yml` on `main`. | Exit 23; redact; no upload. | Run 47335901232 detected canary and confirmed expected status. | **PASS** | [05](assets/05-gitleaks-canary-detection-log.png) |
| TC-02 | Semgrep failure path. | Temporary PR; harmless test rule. | Benign marker. | One blocker; non-zero exit. | Run 47332703156 found one marker; exit 1. | **BLOCKED-AS-EXPECTED** | [04](assets/04-synthetic-sast-gate-failure-step-log.png) |
| TC-03 | Image policy failure path. | Synthetic Trivy JSON; no vulnerable image. | One fixable HIGH record. | `image_gate.py` blocks; exit 1. | Probe reported one blocking item; exit 1. | **BLOCKED-AS-EXPECTED** | [03](assets/03-pr-failed-checks-status.png) |
| TC-04 | Approval guard. | Test job has no AWS permissions. | `APPROVAL_CONFIGURED=false`. | Exit 1 before OIDC. | Run 47332703156 printed guidance; exit 1. | **BLOCKED-AS-EXPECTED** | [09](assets/09-fail-closed-approval-guard-step.png) |
| TC-05 | PR merge enforcement. | PR #6 and repository policy available. | Three checks failed. | Required checks should block merge. | PR remained `mergeable: true`; no protection or rulesets. | **GAP FOUND** | [03](assets/03-pr-failed-checks-status.png) |
| TC-06 | Main security scan. | `main`; ZAP target configured. | Run 47335885807. | Source gates pass; report DAST/IaC findings. | Gitleaks, Semgrep, and source Trivy passed; ZAP 0/2/66; Checkov 311/59/0 soft-fail. | **PASS** | [13](assets/13-main-gitleaks-step.png)–[20](assets/20-zap-non-storable-content-detail.png) |
| TC-07 | Real image policy. | Manual main run; no accept file. | Run 47332720927. | Fixable findings block; unfixable remain listed. | Records: 0 fixable/47 unfixable; scanner: 6 fixable HIGH/114 unfixable (3 CRITICAL). | **BLOCKED-AS-EXPECTED; REMEDIATION OPEN** | [21](assets/21-image-gate-scanner-report.png), [22](assets/22-image-gate-records-report.png) |
| TC-08 | Approval and AWS paths. | Configured environment; historical successful runs. | Runs 47157247283, 46947128217, 46436920866, 45209323746. | Hold current run; verify previous deploy/publish results. | Current run waits; frontend and scanner publication passed historically. Lambda run logged seven updates; current YAML enumerates ten. | **PASS WITH SCOPE LIMITATION** | [08](assets/08-production-approval-gate-ui.png), [23](assets/23-production-review-dialog.png)–[37](assets/37-scanner-cosign-keyless-signing.png) |

Negative tests used synthetic inputs only. PR #6 was closed unmerged and its branch
deleted. Its red checks proved step failure, not merge blocking: the PR remained
mergeable and repository policy required no checks.

### Screenshot evidence and interpretation

All captures are 1280×800 viewport screenshots, not full-page images. Reduced zoom
fits workflow steps; captions state evidence limits.

#### 01 — Active workflow inventory

![Actions workflow inventory](assets/01-repo-actions-workflows-list.png)

The sidebar shows six active workflows plus the disabled historical test entry.
Recent scan and canary runs appear in the run list.

#### 02 — Repository variables

![Repository variables and environment configuration](assets/02-repo-variables-and-environments.png)

The settings view shows role ARNs, region, CloudFront ID, ZAP target, and approval
flag. These are configuration values, not access keys; keep credentials out of the
target variable.

#### 03 — Three failed PR checks, not a merge block

![Failed checks on the temporary PR](assets/03-pr-failed-checks-status.png)

The check view shows all three red synthetic probes together. PR #6 was closed
unmerged, but the API still reported it as mergeable because no required-check
policy existed; this is not evidence that checks block a merge.

#### 04 — Semgrep negative test

![Synthetic Semgrep finding and exit status](assets/04-synthetic-sast-gate-failure-step-log.png)

The harmless test marker produced one blocking finding and exit 1. This verifies
error propagation, not a production vulnerability or a `p/default` finding.

#### 05 — Gitleaks canary

![Expected Gitleaks canary detection](assets/05-gitleaks-canary-detection-log.png)

Gitleaks returned expected exit 23 for the temporary key. Its value was not logged
or uploaded; the workflow passes because detection is the expected outcome.

#### 06 — Main source scan

![Successful Gitleaks run and source scan status](assets/06-security-scan-gitleaks-semgrep-trivy-pass.png)

The expanded Gitleaks log ends with “no leaks found.” Semgrep and Trivy also passed
in run 47335885807; those step results are visible in its full log.

#### 07 — ZAP, Checkov, and report artifact

![ZAP, Checkov, and report upload steps](assets/07-owasp-zap-and-checkov-step-logs.png)

ZAP and Checkov completed, then the artifact uploaded. Run 47335885807 records
ZAP 0/2/66 and Checkov 311/59/0. ZAP retention is seven days; two 403s limited
the crawl.

#### 08 — Production environment review

![Scanner rebuild waiting for production review](assets/08-production-approval-gate-ui.png)

Run 47157247283 is waiting at `approval`; deployment has not started. Administrators
can bypass, and self-review prevention is disabled.

#### 09 — Fail-closed approval guard

![Approval configuration guard failure](assets/09-fail-closed-approval-guard-step.png)

With the flag false, the guard printed setup guidance and exited 1 before credential
configuration. This was not a production deployment.

#### 10 — Frontend OIDC deployment overview

![Frontend role assumption and CloudFront invalidation](assets/10-frontend-oidc-s3-cloudfront-deploy.png)

Run 46947128217 completed the frontend deployment. Focused logs for OIDC, S3, and
CloudFront appear in screenshots 24–26.

#### 11 — Lambda ZIP and updates

![Lambda package size and update step](assets/11-lambda-zip-build-and-update-logs.png)

Run 46436920866 built a 77 KB Python 3.12 package using
`manylinux2014_x86_64` wheels. Its captured output logs seven updates; the current
workflow enumerates ten functions, so the remaining three are not proven by this
historical run. ZIP reproducibility is not established.

#### 12 — Scanner rebuild, ECR, signing, and artifact

![Scanner rebuild step graph](assets/12-scanner-ecr-cosign-and-artifacts.png)

Run 45209323746 completed build, image gate, OIDC, ECR push, signing, and report
upload. Its claims showed the repository, main ref, STS audience, and null
environment. Focused claim, gate, ECR, and signing outputs appear in screenshots
33–37. This run predates the current approval dependency; run 47157247283 shows the
present wait. Image artifact retention is not set explicitly.

### Scanner, DAST, SCA, and IaC triage

| Area | Observed result | Decision |
|---|---|---|
| Gitleaks | Main run found no leaks; canary run detected its synthetic key as expected. | Keep findings blocking; do not upload canary values. |
| Semgrep | Main run succeeded at ERROR threshold; synthetic marker probe returned one blocking finding and exit 1. | Keep ERROR findings blocking; lower severity is outside the current blocking threshold. |
| Source Trivy | Main run passed with CRITICAL/HIGH and `--ignore-unfixed`. | No qualifying blocking source finding in this run; this is not a zero-vulnerability assertion. |
| Image Trivy | Records: 0 fixable, 47 unfixable. Scanner: 6 fixable HIGH, 114 unfixable including 3 CRITICAL. | Scanner image is currently blocked; rebuild/remediate fixable findings and retain a decision for unfixable items. |
| ZAP | 0 FAIL, 2 WARN, 66 PASS; HSTS and non-storable-content warnings; root and `/dev` returned 403. | Improve safe API crawl coverage and triage headers. The baseline is passive and incomplete. |
| Checkov | 311 passed, 59 failed, 0 skipped; `--soft-fail`. | Findings are report-only and do not gate deploys; review separately with infrastructure owners. |

The scanner-image result is time-specific. The older successful scanner rebuild
reported zero fixable findings and 117 unfixable findings, including three CRITICAL,
then pushed and signed digest
`sha256:ee67acfec83b4c50e1a5b543f9877e45600f5728ec037e9213c302f85971408f`.
The later manual image-gate run evaluated a different image build and found six
fixable HIGH findings. Do not treat the earlier pass as clearing the current image.

### GitHub CLI telemetry

`gh workflow list` showed six active workflows:

```text
deploy-frontend                 active
Deploy SecureCare Lambdas       active
image-gate                      active
planted-secret-demo             active
scanner-weekly-rebuild          active
security-scan                   active
```

Selected `gh run list` entries at the evidence snapshot:

```text
47335901232  planted-secret-demo     workflow_dispatch  main                    completed success
47335885807  security-scan            push              main                    completed success
47332720927  image-gate               workflow_dispatch  main                    completed failure
47332703156  ci-gate-verification     pull_request      test/ci-gate-verification completed failure
47157247283  scanner-weekly-rebuild   workflow_dispatch  main                    waiting   -
46947128217  deploy-frontend          push              main                    completed success
46436920866  Deploy SecureCare Lambdas push             main                    completed success
45209323746  scanner-weekly-rebuild   schedule           main                    completed success
```

The temporary PR run and image-gate failure are retained as diagnostic evidence;
neither is a green result. The currently waiting scanner rebuild has not published
an image in that run because production review is pending.

### Additional focused run and artifact evidence

The following captures add the step-level and rendered-artifact detail that is not
legible in the workflow overview screenshots above. They are captured from completed
run logs and downloaded artifacts. No new production run was started for this
evidence set.

#### 13 — Main-run Gitleaks output

![Gitleaks commit scan summary](assets/13-main-gitleaks-step.png)

Run 47335885807 scanned one commit with redaction enabled and reported no leaks.
The step also confirms its SARIF upload completed; the temporary canary is a
separate run and is not included in this artifact.

#### 14 — Main-run Semgrep summary

![Semgrep SAST summary](assets/14-main-semgrep-step.png)

The expanded `p/default` step reports 187 rules, 168 targets, zero findings, and a
successful exit. The separate negative probe in screenshot 04 verifies the
blocking path without describing the marker as a production defect.

#### 15 — Main-run source Trivy summary

![Trivy filesystem scan summary](assets/15-main-source-trivy-step.png)

The source filesystem scan completed with no qualifying CRITICAL/HIGH blocker.
Its output lists the records and scanner dependency manifests; this finding is
limited to the configured severity and `--ignore-unfixed` policy.

#### 16 — Main-run Checkov counts

![Checkov Terraform scan counts](assets/16-main-checkov-summary.png)

The Terraform scan reported 311 passed, 59 failed, and zero skipped checks.
`--soft-fail` keeps these results visible without gating application deployment.
The failures belong to independently maintained infrastructure work and are not
presented as resolved.

#### 17 — Main-run ZAP baseline step

![ZAP baseline log totals](assets/17-main-zap-step-summary.png)

The expanded log reports `FAIL-NEW: 0`, `WARN-NEW: 2`, and `PASS: 66`. The two
warnings include missing HSTS and non-storable content; ZAP also records 403
responses for the root and `/dev` routes.

#### 18 — Rendered ZAP HTML report summary

![Rendered OWASP ZAP report summary](assets/18-zap-rendered-report-summary.png)

This is the actual downloaded HTML artifact, rendered in a browser. Its alert
severity table shows zero High, zero Medium, one Low, one Informational, and zero
False Positives. Those alert severities are distinct from the baseline's
FAIL/WARN/PASS totals in screenshot 17.

#### 19 — ZAP HSTS alert detail

![Strict-Transport-Security alert detail](assets/19-zap-hsts-alert-detail.png)

The report identifies the missing `Strict-Transport-Security` header and lists
affected URLs. The 403 responses constrain what the passive crawl could observe.

#### 20 — ZAP non-storable-content alert detail

![Non-storable content alert detail](assets/20-zap-non-storable-content-detail.png)

The alert records `no-store` evidence and 403 responses for the tested endpoints.
It is a triage item from a passive baseline, not proof of data exposure.

#### 21 — Scanner image-gate artifact

![Scanner image gate report](assets/21-image-gate-scanner-report.png)

The downloaded `image-gate-scanner` report from run 47332720927 lists six
fixable HIGH findings and 114 unfixable findings, including three CRITICAL.
The policy result is `BLOCKED`; this is the current image evidence, not the older
weekly-rebuild pass.

#### 22 — Records image-gate artifact

![Records image gate report](assets/22-image-gate-records-report.png)

The downloaded `image-gate-records` report lists zero fixable findings and 47
unfixable findings, with zero CRITICAL, and returns `PASS`. The report also states
that unfixable findings remain listed rather than being treated as remediated.

#### 23 — Production review dialog

![Pending production deployment review dialog](assets/23-production-review-dialog.png)

The dialog names the `production` environment and its eligible reviewers. The
checkbox remains unchecked and **Approve and deploy** was not selected. This is
evidence of the review boundary, not a completed approval or deployment.

#### 24 — Frontend OIDC role assumption

![Frontend AWS OIDC step](assets/24-frontend-oidc-assumption.png)

Run 46947128217 reports “Assuming role with OIDC” and an assumed-role session ID.
No AWS access key or secret key appears in the log; the role name is determined by
the workflow variable and AWS configuration.

#### 25 — Frontend S3 mirror

![Frontend S3 sync output](assets/25-frontend-s3-sync.png)

The expanded step shows the S3 mirror command and target
`paylogistics-web-project-2026`. The workflow uses `--delete`, so files removed
from the source are removed from the destination as well.

#### 26 — CloudFront invalidation

![CloudFront invalidation response](assets/26-frontend-cloudfront-invalidation.png)

The output identifies distribution `EU8I1IJY0Z7V8`, an invalidation request ID,
and status `InProgress`. It proves the request was accepted, not that every edge
completed cache eviction.

#### 27 — Lambda OIDC role assumption

![Lambda AWS OIDC step](assets/27-lambda-oidc-assumption.png)

Run 46436920866 logs the OIDC role assumption and assumed-role session ID before
the package and update steps. The log does not expose temporary credentials.

#### 28 — Lambda deployment archive

![Lambda ZIP build output](assets/28-lambda-package-archive.png)

The build step produced a 77 KB ZIP. The workflow source installs compatible
`manylinux2014_x86_64` wheels for Python 3.12; the run output confirms the archive
was created, but does not establish byte-for-byte reproducibility.

#### 29 — Lambda update output, first segment

![Lambda update output, first segment](assets/29-lambda-update-functions-1.png)

The historical deployment log begins updating `securecare-appointments`,
`securecare-assignments`, and `securecare-audit` in `eu-west-1`.

#### 30 — Lambda update output, middle segment

![Lambda update output, middle segment](assets/30-lambda-update-functions-2.png)

The expanded tables show the Python 3.12 runtime, handler, and modification
timestamp for early targets, followed by `securecare-cognito-sync`.

#### 31 — Lambda update output, later segment

![Lambda update output, later segment](assets/31-lambda-update-functions-3.png)

The log continues through `securecare-erase` and `securecare-export`, using the
same ZIP artifact for each `update-function-code` operation.

#### 32 — Lambda update output, final segment

![Lambda update output, final segment](assets/32-lambda-update-functions-4.png)

The final visible target is `securecare-files`. At commit `2224d78`, this run logs
seven functions total. The current workflow source enumerates ten; the other three
were not exercised by this historical run, and no new production deployment was
started to manufacture evidence.

#### 33 — Scanner OIDC claim inspection

![Selected GitHub OIDC claims](assets/33-scanner-oidc-claims.png)

Run 45209323746 decoded only selected JWT claims: issuer, subject, audience,
repository, ref, and environment. The bearer token itself is not printed. The
subject is scoped to the repository and `main` ref; `environment` is null for this
historical job.

#### 34 — Scanner image policy step

![Historical scanner image-gate output](assets/34-scanner-image-gate.png)

The weekly rebuild reported zero fixable blockers and 117 unfixable findings,
including three CRITICAL, then returned `PASS`. This older result differs from the
later manual image-gate report in screenshot 21.

#### 35 — ECR push start

![ECR login and repository push](assets/35-scanner-ecr-push-start.png)

The log shows a successful ECR login and the `securecare-scanner` repository in
`eu-west-1`. The runner also reports Docker's temporary credential-file warning;
the job uses a hosted runner and the output contains no credential value.

#### 36 — ECR immutable digest

![ECR image digest](assets/36-scanner-ecr-push-digest.png)

The push log records the digest for the `latest` tag. The signing command uses the
immutable `repository@sha256:digest` reference rather than signing a mutable tag.

#### 37 — Cosign keyless signature

![Cosign keyless signature output](assets/37-scanner-cosign-keyless-signing.png)

Cosign reports ephemeral key generation, certificate retrieval, successful SCT
verification, a transparency-log entry, and the ECR signature push. The output
also warns that signed artifact identity is recorded publicly; this is an expected
property of keyless signing and should be considered before including personal data.

## 10. Added Value, Compliance Evidence, and Engineering Impact

The pipeline replaces static AWS credentials with OIDC, separates scanning from
AWS writes, tests fail-closed paths with synthetic inputs, and records image
digests. The canary does not retain its value. Frontend and Lambda runs prove their
deployment steps executed; the historical scanner run proves ECR publication and
keyless signing.

Remaining owner actions: require checks on `main`; inspect AWS trust and permission
policies; reduce administrator bypass and enable self-review prevention where
appropriate; remediate six fixable scanner findings; improve ZAP coverage; and set
explicit image-artifact retention. Until then, the pipeline retains the documented
merge-policy, image, DAST, and IAM limitations.
