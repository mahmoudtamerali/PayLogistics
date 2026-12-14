#!/usr/bin/env python3
"""Fix the known errors (safe to run more than once) in Terraform-generated generated_04.tf.

Usage: python3 fix_generated_04.py generated_04.tf
Edits only that local file (a .bak copy is kept). Does not contact AWS.
Needs placeholder.zip in the same folder when you run terraform.
"""
import re, shutil, sys

path = sys.argv[1] if len(sys.argv) == 2 else sys.exit(__doc__)
src = open(path, encoding="utf-8").read().split("\n")
shutil.copy(path, path + ".bak")

NULL_SRC = re.compile(r"\s*(filename|image_uri|s3_bucket|s3_key|s3_object_version)\s*=\s*null\s*")
changes = []


def depth_delta(line):
    return line.count("{") - line.count("}")


def fix_lb(body):
    """Drop subnet_mapping blocks; keep the plain subnets list."""
    out, skip, d, n = [], False, 0, 0
    for line in body:
        if not skip and re.match(r"\s*subnet_mapping\s*\{", line):
            skip, d, n = True, 0, n + 1
        if skip:
            d += depth_delta(line)
            if d <= 0:
                skip = False
            continue
        out.append(line)
    if n:
        changes.append(f"  lb: removed {n} subnet_mapping block(s)")
    return out


def fix_lambda(name, body):
    if any('placeholder.zip' in l or 'ignore_changes' in l for l in body):
        return body  # already fixed
    is_image = any(re.match(r'\s*package_type\s*=\s*"Image"', l) for l in body)
    if not is_image:
        body = [l for l in body if not NULL_SRC.fullmatch(l)]
        body.insert(1, '  filename = "placeholder.zip"')
        ignore = "filename, source_code_hash"
    else:
        ignore = "image_uri"
    body = body[:-1] + [f"  lifecycle {{\n    ignore_changes = [{ignore}]\n  }}", body[-1]]
    changes.append(f"  lambda {name}: " + ("image" if is_image else "zip") + " fixed")
    return body


def remove_blocks(body, name, keep_if):
    """Remove nested `name { ... }` blocks unless keep_if(block_lines) is true."""
    out, i, n = [], 0, 0
    while i < len(body):
        if re.match(r"\s*" + name + r"\s*\{\s*$", body[i]):
            j, d = i, 0
            while True:
                d += depth_delta(body[j])
                if d == 0:
                    break
                j += 1
            block = body[i:j + 1]
            if not keep_if(block):
                n += 1
                i = j + 1
                continue
        out.append(body[i]); i += 1
    return out, n


def all_null(block):
    attrs = [l for l in block[1:-1] if "=" in l]
    return not all(re.fullmatch(r"\s*\w+\s*=\s*null\s*", l) for l in attrs)


def fix_tg(body):
    n0 = len(body)
    body = [l for l in body if not re.fullmatch(r"\s*target_control_port\s*=\s*0\s*", l)]
    body, a = remove_blocks(body, "target_failover", all_null)
    body, b = remove_blocks(body, "target_health_state", all_null)
    changes.append(f"  target group: removed {n0 - len(body)} lines (zeros and empty blocks)")
    return body


def fix_listener(body):
    n0 = len(body)
    body = [l for l in body if not re.fullmatch(r"\s*order\s*=\s*0\s*", l)]
    body, _ = remove_blocks(body, "stickiness", lambda b: not any(re.fullmatch(r"\s*duration\s*=\s*0\s*", l) for l in b))
    changes.append(f"  listener: removed {n0 - len(body)} lines (zeros and empty stickiness)")
    return body


out, i = [], 0
while i < len(src):
    m = re.match(r'resource "(\w+)" "(\w+)" \{', src[i])
    if not m:
        out.append(src[i]); i += 1; continue
    j, d = i, 0
    while True:
        d += depth_delta(src[j])
        if d == 0:
            break
        j += 1
    body = src[i:j + 1]
    if m.group(1) == "aws_lb":
        body = fix_lb(body)
    elif m.group(1) == "aws_lb_target_group":
        body = fix_tg(body)
    elif m.group(1) == "aws_lb_listener":
        body = fix_listener(body)
    elif m.group(1) == "aws_lambda_function":
        body = fix_lambda(m.group(2), body)
    out += body
    i = j + 1

open(path, "w", encoding="utf-8").write("\n".join(out))
print("\n".join(changes) or "nothing changed")
print(f"Backup: {path}.bak")
