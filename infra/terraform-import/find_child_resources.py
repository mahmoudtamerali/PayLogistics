#!/usr/bin/env python3
"""Find the linked resources the first inventory did not list.

Read-only: calls only AWS list/get/describe commands. Never reads secret values.
Run from the terraform-import folder:   python3 find_child_resources.py
Writes: stages/06_children.tf  and  review_notes.txt
"""
import glob, json, os, re, shutil, subprocess, sys
from urllib.parse import quote

REGION = "eu-west-1"
HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(HERE, "stages", "06_children.tf")
NOTES = os.path.join(HERE, "review_notes.txt")
AWS = shutil.which("aws") or sys.exit("aws CLI not found")

blocks, notes, errors = [], [], []

# Errors that only mean "this setting is not configured"
NOT_SET = ("NoSuch", "NotFound", "ServerSideEncryptionConfigurationNotFoundError",
           "OwnershipControlsNotFoundError", "LifecyclePolicyNotFoundException",
           "WAFNonexistentItem")


def aws(*args, region=REGION):
    """Run one AWS CLI command. Returns parsed JSON, or None if it failed."""
    cmd = [AWS, *args, "--region", region, "--output", "json", "--no-cli-pager"]
    p = subprocess.run(cmd, capture_output=True, text=True)
    if p.returncode != 0:
        if not any(k in p.stderr for k in NOT_SET):
            errors.append(f"{' '.join(args)}: {p.stderr.strip()}")
        return None
    return json.loads(p.stdout) if p.stdout.strip() else {}


def get(key, *args, **kw):
    return (aws(*args, **kw) or {}).get(key) or []


def name(s):
    n = re.sub(r"[^A-Za-z0-9_]+", "_", s).strip("_").lower()
    return n if n and not n[0].isdigit() else "r_" + n


# Skip anything the earlier stage files already import
known_ids, used = set(), set()
for path in glob.glob(os.path.join(HERE, "stages", "*.tf")):
    if os.path.abspath(path) == OUT:
        continue
    text = open(path, encoding="utf-8").read()
    for t, n, i in re.findall(r'to = (\w+)\.(\w+)\n  id = "([^"]*)"', text):
        known_ids.add((t, i))
        used.add((t, n))


def add(rtype, label, rid, provider=None):
    if (rtype, rid) in known_ids:
        return
    base, n, k = name(label), name(label), 2
    while (rtype, n) in used:
        n, k = f"{base}_{k}", k + 1
    used.add((rtype, n))
    known_ids.add((rtype, rid))
    extra = f"  provider = {provider}\n" if provider else ""
    blocks.append(f'import {{\n{extra}  to = {rtype}.{n}\n  id = "{rid}"\n}}\n')


def ids_from(stage_type):
    return sorted(i for t, i in known_ids if t == stage_type)


who = aws("sts", "get-caller-identity")
if not who or who.get("Account") != "199329817097":
    sys.exit(f"Wrong account or not logged in: {errors or who}")

print("S3...")
checks = [
    ("get-bucket-versioning", "aws_s3_bucket_versioning", "Status"),
    ("get-bucket-encryption", "aws_s3_bucket_server_side_encryption_configuration", None),
    ("get-public-access-block", "aws_s3_bucket_public_access_block", None),
    ("get-bucket-policy", "aws_s3_bucket_policy", None),
    ("get-bucket-lifecycle-configuration", "aws_s3_bucket_lifecycle_configuration", None),
    ("get-bucket-cors", "aws_s3_bucket_cors_configuration", None),
    ("get-bucket-ownership-controls", "aws_s3_bucket_ownership_controls", None),
    ("get-bucket-logging", "aws_s3_bucket_logging", "LoggingEnabled"),
    ("get-bucket-website", "aws_s3_bucket_website_configuration", None),
    ("get-bucket-notification-configuration", "aws_s3_bucket_notification", None),
]
for b in ids_from("aws_s3_bucket"):
    for command, rtype, need in checks:
        res = aws("s3api", command, "--bucket", b)
        if res and (need is None or res.get(need)):
            add(rtype, b, b)

print("IAM...")
for kind in ("role", "user"):
    for who_name in ids_from(f"aws_iam_{kind}"):
        flag = (f"--{kind}-name", who_name)
        for p in get("PolicyNames", "iam", f"list-{kind}-policies", *flag):
            add(f"aws_iam_{kind}_policy", f"{who_name}_{p}", f"{who_name}:{p}")
        for p in get("AttachedPolicies", "iam", f"list-attached-{kind}-policies", *flag):
            add(f"aws_iam_{kind}_policy_attachment",
                f"{who_name}_{p['PolicyName']}", f"{who_name}/{p['PolicyArn']}")
        if kind == "user":
            for g in get("Groups", "iam", "list-groups-for-user", *flag):
                notes.append(f"User {who_name} is in group {g['GroupName']}")
for p in get("OpenIDConnectProviderList", "iam", "list-open-id-connect-providers"):
    add("aws_iam_openid_connect_provider", p["Arn"].split("/", 1)[1], p["Arn"])

print("Lambda...")
for fn in ids_from("aws_lambda_function"):
    conf = aws("lambda", "get-function-configuration", "--function-name", fn)
    if conf:
        notes.append(f"Lambda {fn}: role={conf.get('Role','').split('/')[-1]} "
                     f"handler={conf.get('Handler')} package={conf.get('PackageType')}")
    pol = aws("lambda", "get-policy", "--function-name", fn)
    if pol:
        for s in json.loads(pol["Policy"]).get("Statement", []):
            add("aws_lambda_permission", f"{fn}_{s['Sid']}", f"{fn}/{s['Sid']}")
for m in get("EventSourceMappings", "lambda", "list-event-source-mappings"):
    add("aws_lambda_event_source_mapping",
        m["FunctionArn"].split(":")[-1], m["UUID"])

print("API Gateway...")
for api in ids_from("aws_api_gateway_rest_api"):
    for r in get("items", "apigateway", "get-resources", "--rest-api-id", api, "--embed", "methods"):
        rid, path = r["id"], r.get("path", "/")
        label = path.strip("/") or "root"
        if path != "/":
            add("aws_api_gateway_resource", label, f"{api}/{rid}")
        for verb, m in (r.get("resourceMethods") or {}).items():
            key = f"{api}/{rid}/{verb}"
            add("aws_api_gateway_method", f"{label}_{verb}", key)
            integ = m.get("methodIntegration")
            if integ:
                add("aws_api_gateway_integration", f"{label}_{verb}", key)
                for code in integ.get("integrationResponses") or {}:
                    add("aws_api_gateway_integration_response", f"{label}_{verb}_{code}", f"{key}/{code}")
            for code in m.get("methodResponses") or {}:
                add("aws_api_gateway_method_response", f"{label}_{verb}_{code}", f"{key}/{code}")
    for key, cmd, rtype, field in [
        ("items", "get-authorizers", "aws_api_gateway_authorizer", "name"),
        ("items", "get-models", "aws_api_gateway_model", "name"),
        ("items", "get-request-validators", "aws_api_gateway_request_validator", "name"),
    ]:
        for x in get(key, "apigateway", cmd, "--rest-api-id", api):
            if rtype.endswith("model") and x["name"] in ("Empty", "Error"):
                continue  # created by AWS
            add(rtype, x[field], f"{api}/{x['id']}")
    for g in get("items", "apigateway", "get-gateway-responses", "--rest-api-id", api):
        if not g.get("defaultResponse"):
            add("aws_api_gateway_gateway_response", g["responseType"], f"{api}/{g['responseType']}")
    for s in get("item", "apigateway", "get-stages", "--rest-api-id", api):
        add("aws_api_gateway_stage", s["stageName"], f"{api}/{s['stageName']}")
        add("aws_api_gateway_deployment", s["stageName"], f"{api}/{s['deploymentId']}")

print("Load balancer and ECS...")
for lb in ids_from("aws_lb"):
    for l in get("Listeners", "elbv2", "describe-listeners", "--load-balancer-arn", lb):
        add("aws_lb_listener", f"port_{l['Port']}", l["ListenerArn"])
        for rule in get("Rules", "elbv2", "describe-rules", "--listener-arn", l["ListenerArn"]):
            if not rule.get("IsDefault"):
                add("aws_lb_listener_rule", f"priority_{rule['Priority']}", rule["RuleArn"])
for cluster in ids_from("aws_ecs_cluster"):
    arns = get("serviceArns", "ecs", "list-services", "--cluster", cluster)
    if not arns:
        notes.append(f"ECS cluster {cluster} has no services")
    for a in arns:
        s = a.split("/")[-1]
        add("aws_ecs_service", s, f"{cluster}/{s}")
for fam in get("families", "ecs", "list-task-definition-families", "--status", "ACTIVE"):
    arns = get("taskDefinitionArns", "ecs", "list-task-definitions",
               "--family-prefix", fam, "--status", "ACTIVE", "--sort", "DESC")
    if arns:  # newest revision only
        add("aws_ecs_task_definition", fam, arns[0])
for repo in ids_from("aws_ecr_repository"):
    if aws("ecr", "get-lifecycle-policy", "--repository-name", repo):
        add("aws_ecr_lifecycle_policy", repo, repo)
for ns in ("ecs", "dynamodb", "lambda"):
    for t in get("ScalableTargets", "application-autoscaling", "describe-scalable-targets", "--service-namespace", ns):
        key = f"{ns}/{t['ResourceId']}/{t['ScalableDimension']}"
        add("aws_appautoscaling_target", t["ResourceId"], key)
    for p in get("ScalingPolicies", "application-autoscaling", "describe-scaling-policies", "--service-namespace", ns):
        key = f"{ns}/{p['ResourceId']}/{p['ScalableDimension']}/{p['PolicyName']}"
        add("aws_appautoscaling_policy", p["PolicyName"], key)

print("Events and messaging...")
for r in get("Rules", "events", "list-rules"):
    if r.get("ManagedBy"):
        continue
    add("aws_cloudwatch_event_rule", r["Name"], r["Name"])
    for t in get("Targets", "events", "list-targets-by-rule", "--rule", r["Name"]):
        add("aws_cloudwatch_event_target", f"{r['Name']}_{t['Id']}", f"{r['Name']}/{t['Id']}")
for topic in ids_from("aws_sns_topic"):
    for s in get("Subscriptions", "sns", "list-subscriptions-by-topic", "--topic-arn", topic):
        if s["SubscriptionArn"].startswith("arn:"):
            add("aws_sns_topic_subscription", s["Protocol"], s["SubscriptionArn"])
        else:
            notes.append(f"Unconfirmed SNS subscription on {topic} (cannot be imported)")

print("Cognito, KMS, CloudFront, WAF, certificates, CloudTrail...")
for p in get("UserPools", "cognito-idp", "list-user-pools", "--max-results", "60"):
    pid = p["Id"]
    add("aws_cognito_user_pool", p["Name"], pid)
    for c in get("UserPoolClients", "cognito-idp", "list-user-pool-clients", "--user-pool-id", pid):
        add("aws_cognito_user_pool_client", c["ClientName"], f"{pid}/{c['ClientId']}")
    for g in get("Groups", "cognito-idp", "list-groups", "--user-pool-id", pid):
        add("aws_cognito_user_group", g["GroupName"], f"{pid}/{g['GroupName']}")
    desc = aws("cognito-idp", "describe-user-pool", "--user-pool-id", pid) or {}
    domain = desc.get("UserPool", {}).get("Domain")
    if domain:
        add("aws_cognito_user_pool_domain", domain, domain)
for p in get("IdentityPools", "cognito-identity", "list-identity-pools", "--max-results", "60"):
    add("aws_cognito_identity_pool", p["IdentityPoolName"], p["IdentityPoolId"])
for k in get("Keys", "kms", "list-keys"):
    meta = (aws("kms", "describe-key", "--key-id", k["KeyId"]) or {}).get("KeyMetadata", {})
    if meta.get("KeyManager") == "CUSTOMER" and meta.get("KeyState") != "PendingDeletion":
        add("aws_kms_key", meta.get("Description") or k["KeyId"], k["KeyId"])
        for a in get("Aliases", "kms", "list-aliases", "--key-id", k["KeyId"]):
            add("aws_kms_alias", a["AliasName"], a["AliasName"])
oac = (aws("cloudfront", "list-origin-access-controls") or {}).get("OriginAccessControlList", {})
for o in oac.get("Items", []):
    add("aws_cloudfront_origin_access_control", o["Name"], o["Id"])
for scope, region, prov in [("REGIONAL", REGION, None), ("CLOUDFRONT", "us-east-1", "aws.us_east_1")]:
    for w in get("WebACLs", "wafv2", "list-web-acls", "--scope", scope, region=region):
        add("aws_wafv2_web_acl", w["Name"], f"{w['Id']}/{w['Name']}/{scope}", prov)
for region, prov in [(REGION, None), ("us-east-1", "aws.us_east_1")]:
    for c in get("CertificateSummaryList", "acm", "list-certificates", region=region):
        add("aws_acm_certificate", c["DomainName"], c["CertificateArn"], prov)
for t in get("trailList", "cloudtrail", "describe-trails", "--no-include-shadow-trails"):
    add("aws_cloudtrail", t["Name"], t["TrailARN"])

print("Review checks...")
for e in get("Addresses", "ec2", "describe-addresses"):
    state = "in use" if e.get("AssociationId") else "NOT ASSOCIATED (still billed)"
    notes.append(f"Elastic IP {e['AllocationId']} {e.get('PublicIp')}: {state}")
owned = {i for _, i in known_ids}
for s in get("Stacks", "cloudformation", "describe-stacks"):
    res = get("StackResourceSummaries", "cloudformation", "list-stack-resources", "--stack-name", s["StackName"])
    notes.append(f"CloudFormation stack {s['StackName']}: {len(res)} resources")
    for r in res:
        pid = r.get("PhysicalResourceId", "")
        flag = "  <-- ALSO IN IMPORT FILES, remove that import block" if pid in owned else ""
        notes.append(f"    {r['ResourceType']} {pid}{flag}")

with open(OUT, "w", encoding="utf-8") as f:
    f.write("\n".join(blocks))
with open(NOTES, "w", encoding="utf-8") as f:
    f.write("\n".join(notes + ["", "ERRORS:"] + (errors or ["none"])) + "\n")
print(f"\n{len(blocks)} import blocks -> {OUT}\nNotes -> {NOTES}  ({len(errors)} errors)")
