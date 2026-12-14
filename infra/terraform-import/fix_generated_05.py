#!/usr/bin/env python3
"""Fix the known errors in Terraform-generated generated_05.tf (safe to run more than once).

Usage: python3 fix_generated_05.py generated_05.tf
Edits only that local file (a .bak copy is kept). Does not contact AWS.
"""
import re, shutil, sys

path = sys.argv[1] if len(sys.argv) == 2 else sys.exit(__doc__)
src = open(path, encoding="utf-8").read().split("\n")
shutil.copy(path, path + ".bak")

# resource type -> full-line patterns to delete (values that mean "not set")
DROP = {
    "aws_cloudwatch_metric_alarm": [
        r"datapoints_to_alarm\s*=\s*0",
        r"evaluation_interval\s*=\s*(0|null)",
        r"evaluation_criteria\s*=\s*(\[\]|null)",
    ],
}
# resource type -> nested blocks to delete when every value inside is null/empty
EMPTY_BLOCKS = {"aws_cloudwatch_metric_alarm": ["evaluation_criteria"]}

changes = []
delta = lambda l: l.count("{") - l.count("}")
EMPTY = re.compile(r"\s*\w+\s*=\s*(null|0|false|\[\]|\{\}|\"\")\s*")


def drop_empty_blocks(body, name):
    out, i, n = [], 0, 0
    while i < len(body):
        if re.match(r"\s*" + name + r"\s*\{\s*$", body[i]):
            j, d = i, 0
            while True:
                d += delta(body[j])
                if d == 0:
                    break
                j += 1
            inner = [l for l in body[i + 1:j] if l.strip()]
            if all(EMPTY.fullmatch(l) for l in inner):
                n, i = n + 1, j + 1
                continue
        out.append(body[i]); i += 1
    return out, n


out, i = [], 0
while i < len(src):
    m = re.match(r'resource "(\w+)" "(\w+)" \{', src[i])
    if not m:
        out.append(src[i]); i += 1; continue
    j, d = i, 0
    while True:
        d += delta(src[j])
        if d == 0:
            break
        j += 1
    body, rtype = src[i:j + 1], m.group(1)
    before = len(body)
    pats = DROP.get(rtype, [])
    body = [l for l in body if not any(re.fullmatch(r"\s*" + p + r"\s*", l) for p in pats)]
    for blk in EMPTY_BLOCKS.get(rtype, []):
        body, _ = drop_empty_blocks(body, blk)
    if len(body) != before:
        changes.append(f"  {rtype}.{m.group(2)}: removed {before - len(body)} lines")
    out += body
    i = j + 1

open(path, "w", encoding="utf-8").write("\n".join(out))
print("\n".join(changes) or "nothing changed")
print(f"Backup: {path}.bak")
