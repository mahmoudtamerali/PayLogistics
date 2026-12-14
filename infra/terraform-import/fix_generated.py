#!/usr/bin/env python3
"""Remove invalid empty/conflicting settings from Terraform-generated network code.

Usage: python3 fix_generated.py generated_01.tf
Edits only that local file (a .bak copy is kept). Does not contact AWS.
"""
import re, shutil, sys

# resource type -> lines to delete
DROP = {
    "aws_subnet": [r"availability_zone_id\s*=.*",
                   r"enable_lni_at_device_index\s*=\s*0",
                   r"map_customer_owned_ip_on_launch\s*=\s*false"],
    "aws_vpc": [r"ipv6_netmask_length\s*=\s*0"],
    "aws_vpc_endpoint": [r"private_dns_specified_domains\s*=\s*(\[\]|null)"],
}

path = sys.argv[1] if len(sys.argv) == 2 else sys.exit(__doc__)
lines = open(path, encoding="utf-8").read().split("\n")
shutil.copy(path, path + ".bak")

out, rtype, removed, nulled = [], None, 0, 0
for line in lines:
    m = re.match(r'resource "(\w+)"', line)
    if m:
        rtype = m.group(1)
    if any(re.fullmatch(r"\s*" + p + r"\s*", line) for p in DROP.get(rtype, [])):
        removed += 1
        continue
    if rtype == "aws_route_table":  # "" is rejected; null means "not set"
        line, n = re.subn(r'(=\s*)""', r"\1null", line)
        nulled += n
    out.append(line)

open(path, "w", encoding="utf-8").write("\n".join(out))
print(f"Removed {removed} lines, changed {nulled} empty strings to null. Backup: {path}.bak")
