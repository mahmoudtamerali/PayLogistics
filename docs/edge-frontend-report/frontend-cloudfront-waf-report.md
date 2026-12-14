# SecureCare Health — Frontend, CloudFront & AWS WAF Security Report

**Program / Course:** Digital Egypt Pioneers Initiative (DEPI) — Cloud Security Project (Project 5)  
**Application:** SecureCare Health (`https://outship.me`)  
**Edge Entry Point:** Amazon CloudFront (`paylogistics-dist`, ID: `EU8I1IJY0Z7V8`) protected by AWS WAF (`SecureCare-WAF`)  
**Date:** December 3, 2026

> **Repository Naming Note:** Early cloud infrastructure folders and resources retain their initial workspace names (`PayLogistics`, S3 bucket `paylogistics-web-project-2026`, CloudFront distribution `paylogistics-dist`), while the live medical application, domain (`https://outship.me`), and security policies operate under the **SecureCare Health** brand.

---

## Executive Summary

**SecureCare Health** is a cloud-hosted healthcare web portal connecting patients, physicians, and clinic staff over an encrypted, firewall-protected delivery path at **`https://outship.me`**. This report covers the security engineering, deployment, and live verification of the **web application and AWS edge perimeter** (Amazon S3, Amazon CloudFront, custom security headers with Content Security Policy, and AWS WAFv2).

Rather than exposing storage buckets or backend APIs directly to the public internet, all user traffic passes through a single CloudFront edge entry point protected by AWS WAF. Static website files remain completely private inside S3, patient sign-in uses OAuth 2.0 Authorization Code flow with PKCE via Amazon Cognito, and every HTTP response carries an active Content Security Policy (`SecureCare-CSP-HeadersPolicy`) alongside HSTS and clickjacking protections.

| Security Area | What Was Implemented & Proven |
| :--- | :--- |
| **Private Website Hosting** | S3 Block Public Access is turned on; only CloudFront reads site files via Origin Access Control (OAC). Direct bucket URL access returns HTTP `403 AccessDenied`. |
| **Single-Domain Edge Routing** | CloudFront serves website files (`Default (*)`) and proxies backend API calls (`/api/*`) under `https://outship.me`, eliminating cross-origin browser friction on API requests. |
| **Content Security Policy & Edge Headers** | Custom policy **`SecureCare-CSP-HeadersPolicy`** enforces `Content-Security-Policy`, HSTS (`1 year`), `X-Content-Type-Options`, `X-Frame-Options`, `Referrer-Policy`, and `X-XSS-Protection` across both static and API routes with **zero browser console violations**. |
| **HTTPS & Fast Brotli Delivery** | Plain HTTP (`http://outship.me`) permanently redirects (`301`) to HTTPS, legacy TLS 1.1 connections are rejected (TLS 1.2+ only), and Brotli compression shrinks core HTML/CSS/JS payloads by **`73.6%` combined** (`48,152 B` down to `12,705 B`). |
| **Web Application Firewall (`SecureCare-WAF`)** | AWS WAF enforces common OWASP rules, SQL injection filtering, API security rules, and IP rate limiting (`500` requests per 5 minutes). All XSS/SQLi test probes and post-threshold rate-limit checks were blocked with HTTP `403`. |
| **Authenticated Patient Uploads** | Patients upload medical files straight to a separate private bucket (`securecare-uploads-199329817097`) using short-lived pre-signed URLs with CORS restricted to `https://outship.me` and local development origins (`http://localhost:8080`, `http://localhost:3000`), with no wildcard (`*`). |

---

## 1. Scope, Architecture & Deployed AWS Resources

### 1.1 Ownership & Scope Boundary

- **Covered in This Deliverable:** Static frontend web pages (`HTML/CSS/JS`), browser session & Cognito PKCE integration, private S3 website hosting with OAC, uploads bucket CORS configuration, CloudFront caching/routing/compression, custom CSP response headers, and AWS WAFv2 rules and monitoring.
- **External Backend Boundary:** Downstream API Gateway authentication checks (`cognito` JWT authorizer on `22` REST methods inside `securecare-api`), compute services, database queries, and upload malware scanning operate behind the `/api/*` edge route and are outside the direct scope of this edge-security deliverable.

### 1.2 End-to-End Request Flow

```mermaid
flowchart LR
    U["User Browser\n(https://outship.me)"] --> W["AWS WAFv2\n(SecureCare-WAF)"]
    W -->|Inspects all traffic| CF["CloudFront Edge\n(paylogistics-dist)\n+ SecureCare-CSP-HeadersPolicy"]
    CF -->|Default: Static files via OAC| S3W["Private Website S3\n(paylogistics-web-project-2026)"]
    CF -->|/api/*: Uncached API proxy| APIGW["API Gateway (/dev)\n(h3e3y51de3)"]
    U <-->|OAuth 2.0 + PKCE login| COG["Amazon Cognito\n(eu-west-1_S51fCYW5c)"]
    U -->|Presigned upload URL\nCORS: outship.me + localhost dev| S3U["Private Uploads S3\n(securecare-uploads-199329817097)"]
```

Every browser request arrives at AWS WAF before reaching CloudFront. Clean traffic for website pages goes privately to S3 via Origin Access Control, while `/api/*` calls bypass edge caching and forward directly to API Gateway (`securecare-api`). Login happens directly with Amazon Cognito over HTTPS, and document uploads move safely to the private uploads bucket using short-lived pre-signed URLs.

### 1.3 Deployed AWS Resources

| Component | Deployed Resource / Identifier | Role in Architecture |
| :--- | :--- | :--- |
| **CDN & TLS Termination** | `paylogistics-dist` (`EU8I1IJY0Z7V8`, `d2prrwpj8h3rf1.cloudfront.net`) | Routes `/` and `/api/*`, redirects HTTP to HTTPS, compresses static assets, and injects security headers. |
| **Response Headers Policy** | `SecureCare-CSP-HeadersPolicy` (`6c6d2b01-10df-4c70-b867-a40b3292dbb7`) | Applies HSTS, CSP, `nosniff`, `SAMEORIGIN`, `Referrer-Policy`, and `X-XSS-Protection` with Origin Override on all paths. |
| **Edge Firewall** | `SecureCare-WAF` (`WAFv2`) | Inspects HTTP requests using 3 AWS managed rule groups and 1 per-IP rate-limiting rule. |
| **Website Origin (S3)** | `paylogistics-web-project-2026` (`eu-west-1`) | Stores HTML, CSS, JS, and images privately; accessible only by CloudFront via OAC `E3Q38QBU0IU3I6`. |
| **Uploads Bucket (S3)** | `securecare-uploads-199329817097` (`eu-west-1`) | Receives patient file uploads via short-lived pre-signed URLs (CORS restricted to `https://outship.me` and local development origins). |
| **Backend API Origin** | `h3e3y51de3.execute-api.eu-west-1.amazonaws.com` (stage `/dev`) | Hosts authenticated healthcare REST APIs behind `/api/*` using a Cognito JWT authorizer. |
| **Identity Provider** | Amazon Cognito (`eu-west-1_S51fCYW5c`) | Authenticates users via OAuth 2.0 Authorization Code flow with PKCE and issues session tokens. |

### 1.4 Key Design Decisions

- **Plain Modern JavaScript Without Build Bloat:** Keeping the frontend in clean HTML, CSS, and `12` native JavaScript modules (`~210 KB` of application code before clinic photography) avoids third-party frontend package risk and simplifies code auditing.
- **Same-Origin Edge Proxy (`/api/*`):** Serving both the UI and API under `https://outship.me` ensures all API requests pass through AWS WAF automatically and avoids browser cross-site cookie or CORS headaches.
- **Single-Edge Protection Without Extra WAF Overhead:** Website files stay locked via S3 Origin Access Control, while `/api/*` traffic routes through CloudFront and `SecureCare-WAF` before API Gateway enforces Cognito JWT authorization across all `22` REST methods—delivering unified edge firewall protection without attaching and paying for a duplicate regional WAF.
- **Tab-Scoped Session Storage:** Tokens are stored in browser `sessionStorage` rather than persistent cookies or long-lived `localStorage`, so tokens clear automatically when the tab closes and cannot be sent accidentally on third-party cross-site requests.

---

## 2. Web Application & Session Security

### 2.1 Application Hardening & Login Flow

1. **Zero Unsafe DOM Injection (`0` findings):** All client views across the `7` HTML pages and `12` JavaScript files build text and elements safely instead of injecting raw HTML strings (`0` `innerHTML`, `outerHTML`, or `eval()` calls, verified across source files), preventing client-side script injection even if malformed data appears.
2. **OAuth 2.0 Login with PKCE:** Clicking Sign In redirects the user to Amazon Cognito with a random `state` token and a cryptographic PKCE challenge. When Cognito returns an authorization code, the browser exchanges it for Cognito session tokens and attaches the `IdToken` cleanly in the `Authorization` header of API requests.
3. **Automatic Session Checks & Input Validation:** A background timer checks session health every `15` seconds and signs the user out automatically upon token expiry. Form inputs and upload metadata are also validated on the client before reaching the backend.

### 2.2 Live Frontend Verification

![Live public homepage on https://outship.me](screenshots/edge-frontend/01-public-landing.png)

*Figure 1 — Live SecureCare Health homepage (`https://outship.me`) displaying the public navigation, clinic branding, and unauthenticated guest indicator.*

![Authenticated patient portal view on https://outship.me/portal.html](screenshots/edge-frontend/02-patient-portal.png)

*Figure 2 — Authenticated Patient Portal (`https://outship.me/portal.html`) signed in via Amazon Cognito with PKCE, displaying the active patient dashboard cleanly without error banners.*

![SecureCare Health Security and Trust overview page](screenshots/edge-frontend/03-security-trust-page.png)

*Figure 3 — Live Security & Trust page (`https://outship.me/security.html`) explaining session integrity, role-based care-team authorization, upload screening, and access auditing for patients and reviewers.*

---

## 3. Private Storage & Upload Controls

All static website assets live inside a private S3 bucket (`paylogistics-web-project-2026`). Public access is disabled completely; instead, an S3 bucket policy grants read access strictly to CloudFront distribution `EU8I1IJY0Z7V8`. Meanwhile, medical document uploads go to a dedicated uploads bucket (`securecare-uploads-199329817097`) restricted by Cross-Origin Resource Sharing (CORS) so uploads are accepted only from `https://outship.me` and local development origins (`http://localhost:8080`, `http://localhost:3000`), with no wildcard (`*`).

![Private S3 bucket policy allowing only CloudFront OAC](screenshots/edge-frontend/04-s3-private-oac-policy.png)

*Figure 4 — Website S3 bucket policy granting `s3:GetObject` strictly to `cloudfront.amazonaws.com` when the source matches distribution `EU8I1IJY0Z7V8`.*

![Direct S3 object request blocked with 403 AccessDenied](screenshots/edge-frontend/05-s3-direct-access-denied.png)

*Figure 5 — Direct request to the raw S3 bucket endpoint blocked with HTTP `403 AccessDenied`, proving users cannot bypass CloudFront or AWS WAF.*

![S3 uploads bucket CORS configuration restricted to outship.me and localhost dev origins](screenshots/edge-frontend/06-s3-uploads-cors.png)

*Figure 6 — Uploads bucket (`securecare-uploads-199329817097`) CORS rule restricting `AllowedOrigins` strictly to `https://outship.me` and local development ports (`http://localhost:8080`, `http://localhost:3000`) with no wildcard (`*`).*

Direct command-line verification confirmed both buckets return `403 AccessDenied` on unauthenticated `GET` requests, while a simulated browser preflight (`OPTIONS`) request from `https://outship.me` to the uploads bucket succeeded (`200 OK`) as designed.

---

## 4. CloudFront Edge Routing, Security Headers & Compression

### 4.1 Routing, Security Headers & Active CSP

CloudFront distribution `paylogistics-dist` (`EU8I1IJY0Z7V8`) separates traffic cleanly into two path behaviors, both enforcing HTTPS redirection (`Redirect HTTP to HTTPS`) and attaching our custom response headers policy **`SecureCare-CSP-HeadersPolicy`**:

- **`/api/*` (Precedence `0`):** Forwards requests uncached (`Managed-CachingDisabled`) to API Gateway stage `/dev`, ensuring private patient responses include `Cache-Control: no-store` and are never shared across edge caches.
- **`Default (*)` (Precedence `1`):** Serves static HTML, CSS, JavaScript, and images from S3 with `Managed-CachingOptimized` edge caching and compression enabled.

![CloudFront distribution behaviors with SecureCare-CSP-HeadersPolicy](screenshots/edge-frontend/07a-cloudfront-behaviors.png)

*Figure 7 — CloudFront Behaviors tab (`Last modified: December 3, 2026`) showing `/api/*` and `Default (*)` both enforcing `Redirect HTTP to HTTPS` and **`SecureCare-CSP-HeadersPolicy`**. (Note: `/api/*` keeps its original CloudFront origin identifier `80eoy1uwqk...`, which points to API `h3e3y51de3` shown in Figure 9.)*

![SecureCare-CSP-HeadersPolicy custom CloudFront policy details](screenshots/edge-frontend/07c-cloudfront-csp-policy.png)

*Figure 8 — Inside `SecureCare-CSP-HeadersPolicy` (`6c6d2b01-10df-4c70-b867-a40b3292dbb7`), confirming all six security headers and the full `Content-Security-Policy` rule with Origin Override enabled.*

| Security Header | Live Value Enforced on Every Response | Protection Provided |
| :--- | :--- | :--- |
| **`Content-Security-Policy`** | `default-src 'self'; style-src 'self' 'unsafe-inline'; connect-src 'self' https://eu-west-1s51fcyw5c.auth.eu-west-1.amazoncognito.com https://*.s3.eu-west-1.amazonaws.com; object-src 'none'; frame-ancestors 'none'` | Allows scripts only from `outship.me`, limits API/upload connections strictly to `outship.me`, Cognito, and S3, disables legacy plugins, and blocks external framing (`'unsafe-inline'` in `style-src` supports existing HTML layout attributes while scripts remain strictly `'self'`). |
| **`Strict-Transport-Security`** | `max-age=31536000` | Tells browsers to use HTTPS exclusively for one year. |
| **`X-Content-Type-Options`** | `nosniff` | Prevents browsers from misinterpreting file MIME types. |
| **`X-Frame-Options`** | `SAMEORIGIN` | Legacy clickjacking safeguard complementing CSP `frame-ancestors 'none'`. |
| **`Referrer-Policy`** | `strict-origin-when-cross-origin` | Strips full patient URL paths when navigating to outside sites. |
| **`X-XSS-Protection`** | `1` | Enables legacy browser XSS filtering where supported. |

Live inspection in Chrome DevTools across both `https://outship.me/` and `https://outship.me/security.html` verified **0 console errors, 0 console warnings, and 0 CSP policy violations**, confirming all styles, scripts, and clinic photos load cleanly under the live CSP.

![CloudFront WAF association and dual origins tab](screenshots/edge-frontend/07b-cloudfront-waf-and-origins.png)

*Figure 9 — CloudFront Security and Origins view showing CloudFront `Pay-as-you-go` billing, `SecureCare-WAF (WAFv2)` enabled, and both configured origins: private S3 (OAC `E3Q38QBU0IU3I6`) and API Gateway (`/dev`).*

### 4.2 Measuring Brotli Edge Compression (`73.6%` Saved)

Under `Managed-CachingOptimized`, CloudFront automatically compresses text assets using **Brotli (`br`)** when supported by the client browser. To measure the real bandwidth savings rather than guessing, we compared live uncompressed transfers (`curl -s`) against Brotli-encoded transfers (`curl -sH "Accept-Encoding: br"`) using:

$$\text{Bandwidth Saved (\%)} = \frac{\text{Uncompressed Bytes} - \text{Brotli Bytes}}{\text{Uncompressed Bytes}} \times 100$$

| Asset Path | Uncompressed Size | Brotli Size (`Content-Encoding: br`) | Edge Cache Status | Bandwidth Saved |
| :--- | :---: | :---: | :---: | :---: |
| `/` (`index.html`) | `12,141 B` | `3,176 B` | `Hit from cloudfront` | **`73.8%`** |
| `/css/public.css` | `10,899 B` | `2,301 B` | `Hit from cloudfront` | **`78.9%`** |
| `/js/portal.js` | `11,363 B` | `3,256 B` | `Hit from cloudfront` | **`71.3%`** |
| `/js/api.js` | `13,749 B` | `3,972 B` | `Hit from cloudfront` | **`71.1%`** |
| **Combined Total (4 core files)** | **`48,152 B`** | **`12,705 B`** | **Verified live** | **`73.6%`** |

Sample live response headers from `https://outship.me/` and `https://outship.me/api/patients/me` confirmed both edge caching behavior and consistent security header injection:

```http
GET https://outship.me/  (Accept-Encoding: br)
-> HTTP/1.1 200 OK | Content-Encoding: br | Vary: Accept-Encoding | X-Cache: Hit from cloudfront
-> Content-Security-Policy + HSTS + X-Content-Type-Options + X-Frame-Options + Referrer-Policy + X-XSS-Protection

GET https://outship.me/api/patients/me  (no token)
-> HTTP/1.1 401 Unauthorized | Cache-Control: no-store | Access-Control-Allow-Origin: https://outship.me
-> Same 6 security headers injected by SecureCare-CSP-HeadersPolicy
```

---

## 5. Edge Firewall (AWS WAF), Live Attack Tests & Telemetry

### 5.1 Web ACL Rule Set (`SecureCare-WAF`)

`SecureCare-WAF` sits in front of CloudFront so malicious traffic is stopped globally at the AWS edge before reaching S3 or backend APIs. It combines three AWS Managed Rule groups with one custom rate-limiting rule:

| Priority | Rule Name | Rule Type | Purpose |
| :---: | :--- | :--- | :--- |
| `0` | **`AWSManagedRulesCommonRuleSet`** | AWS Managed Rule Group | Blocks common web attacks, cross-site scripting (XSS), and suspicious request payloads. |
| `2` | **`AWSManagedRulesSQLiRuleSet`** | AWS Managed Rule Group | Inspects query parameters, paths, and bodies for SQL injection patterns. |
| `3` | **`AWSManagedRulesAPISecurityRuleSet`** | AWS Managed Rule Group | Defends `/api/*` routes against malformed payloads and automated API misuse. |
| `4` | **`Rate_Limiting_Rule`** | Custom Rate-Based Rule | Blocks any single IP exceeding **`500` requests within a 5-minute window**. |

![SecureCare-WAF rules overview in AWS WAF console](screenshots/edge-frontend/08a-waf-rules-full.png)

*Figure 10 — Active rules inside `SecureCare-WAF` protecting CloudFront globally (`EU8I1IJY0Z7V8`).*

![Rate_Limiting_Rule 500-request 5-minute threshold](screenshots/edge-frontend/08b-waf-rate-limit-rule.png)

*Figure 11 — Custom `Rate_Limiting_Rule` detail confirming the per-IP threshold of `500` requests per 5 minutes.*

### 5.2 Live Security & Attack Verification

Every edge control was tested directly against the live domain (`https://outship.me`) rather than relying solely on AWS Console settings:

1. **HTTPS Redirect & Protocol Enforcement:** Requesting plain `http://outship.me/` returned `HTTP/1.1 301 Moved Permanently` redirecting to `https://outship.me/`. Legacy TLS 1.1 connection attempts were refused at handshake, confirming modern TLS 1.2+ enforcement.
2. **XSS & SQL Injection Blocking (Browser + CLI):** Benign test strings mimicking XSS (`/?q=<script>alert(1)</script>`) and SQL injection (`/?q=' OR 1=1--`) were sent in both Chrome and command-line tests (`2` XSS probes and `2` SQLi probes). Every probe returned HTTP **`403 Forbidden`** (`Request blocked.`) immediately from CloudFront/WAF without reaching S3 or the API—while still preserving edge security headers.
3. **Rate-Limit Flood Verification (`500` req / 5 min):** To test `Rate_Limiting_Rule` without impacting real users, an automated test script sent **`608` rapid GET requests over `~9.5` seconds** from a single IP, then polled the endpoint every `3` seconds while AWS WAF updated its distributed edge counters across edge locations. Within **`~39` seconds** of starting the burst, follow-up checks began receiving HTTP **`403`**, confirming the threshold triggered cleanly (`3` blocked checks captured before ending the test).

![Live Chrome screenshot showing CloudFront 403 block on XSS probe](screenshots/edge-frontend/09-browser-waf-403-block.png)

*Figure 12 — Live Chrome browser view of an XSS query probe (`/?q=%3Cscript%3Ealert(1)%3C/script%3E`) immediately intercepted at the edge with CloudFront/WAF `403 ERROR — Request blocked.`*

| Security Control Tested | How It Was Verified | Observed Live Outcome | Status |
| :--- | :--- | :--- | :---: |
| **HTTP -> HTTPS Redirect** | `curl -I http://outship.me/` | Returned `301 Moved Permanently` to `https://outship.me/` | **Pass** |
| **Legacy TLS 1.1 Rejection** | Forced TLS 1.1 handshake via `curl` and Python SSL | Handshake rejected cleanly; only TLS 1.2+ accepted | **Pass** |
| **Direct S3 Origin Lock** | Direct HTTP GET requests to both S3 bucket URLs | Returned `403 AccessDenied` on both buckets | **Pass** |
| **Uploads Bucket CORS** | Simulated preflight (`OPTIONS`) from `https://outship.me` | Returned `200 OK` allowing `https://outship.me` origin | **Pass** |
| **Custom CSP & 6 Headers** | Live headers on `/` and `/api/patients/me` + Chrome console | All 6 headers active; **0 CSP console errors** on live pages | **Pass** |
| **Brotli Edge Compression** | Raw vs `Accept-Encoding: br` byte measurement (4 core files) | **`73.6%` combined reduction** (`48,152 B` -> `12,705 B`) | **Pass** |
| **API Caching Bypass** | Unauthenticated `GET /api/patients/me` through CloudFront | Returned live `401` (`Cache-Control: no-store`), never cached | **Pass** |
| **XSS & SQLi Protection** | Browser + `4` CLI attack probes (`<script>`, `' OR 1=1--`) | Every test probe blocked at edge with HTTP `403` | **Pass** |
| **Per-IP Rate Limiting** | `608` rapid requests (`~9.5s`) + `3s` follow-up checks | Blocked checks returned HTTP `403` once counters updated (~39s) | **Pass** |

### 5.3 WAF Metrics, Sampled Requests & CloudWatch Logs

AWS WAF visibility combines quick edge dashboards (last 24 hours + 3-hour sampled requests) with full CloudWatch Logs queries for deeper audit inspection.

![AWS WAF dashboard traffic counts and sampled blocked requests](screenshots/edge-frontend/10a-waf-sampled-requests.png)

*Figure 13 — AWS WAF Dashboard (`Last 1 day`) displaying `953` total requests (`942` allowed, `11` blocked) and live sampled blocked queries including the XSS and SQLi browser tests.*

![CloudWatch Logs Insights query displaying 15 blocked WAF events](screenshots/edge-frontend/10b-cloudwatch-waf-logs.png)

*Figure 14 — CloudWatch Logs Insights query filtering `action = "BLOCK"`, displaying `15` total blocked records from the live Dec 2–3 verification timeline (`AWSManagedRulesCommonRuleSet`, `AWSManagedRulesSQLiRuleSet`, browser follow-ups, and `3` `Rate_Limiting_Rule` flood blocks).*

> **Note on `11` vs. `15` Blocked Counts:** Both Figure 13 (`Last 1 day`) and Figure 14 (`Custom (1d)`) span the same 24-hour verification window across Dec 2–3. CloudWatch Logs records all `15` blocked events (`4` CLI probes + `3` `Rate_Limiting_Rule` events + `8` browser probes and `/favicon.ico` follow-ups across Dec 2–3), while the AWS WAF Dashboard metric summary (`11`) reflects dashboard aggregation lag for the latest `4` Dec 3 browser events already visible inside its own Sampled Requests panel.

### 5.4 Monthly Cost Summary

| Service | Pricing Model | Monthly Cost for Low-Traffic / Demo Usage |
| :--- | :--- | :--- |
| **Amazon S3 + CloudFront** | `Pay-as-you-go` | `$0 – $3/month` (typically covered under AWS Free Tier for low demo volume) |
| **AWS WAFv2 (`SecureCare-WAF`)** | Fixed ACL + per-rule fee + traffic | `$9/month` base (`$5` Web ACL + `4 rules × $1`) + `$0.60` per 1M requests |

---

## 6. Conclusion

By combining private S3 storage (OAC), single-domain CloudFront routing, a live custom **Content Security Policy (`SecureCare-CSP-HeadersPolicy`)**, Brotli edge compression (`73.6%` payload savings), and **`SecureCare-WAF`** filtering with per-IP rate limiting, **SecureCare Health (`https://outship.me`)** delivers a hardened, high-speed healthcare web perimeter. Every architectural layer documented in this report was independently tested against the live environment—confirming zero direct bucket exposure, zero browser CSP console violations, encrypted HTTPS enforcement, and real-time edge blocking of XSS, SQL injection, and request flood probes.
