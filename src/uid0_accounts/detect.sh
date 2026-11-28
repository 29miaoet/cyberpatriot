#!/usr/bin/env bash
set -euo pipefail
CONFIG="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/rootAccounts.json"
python3 - "$CONFIG" <<'PY'
import json
import re
import subprocess
import sys

try:
    with open(sys.argv[1], encoding="utf-8") as stream:
        data = json.load(stream)
except (OSError, json.JSONDecodeError) as exc:
    print(f"uid0_accounts: invalid root account configuration: {exc}", file=sys.stderr)
    raise SystemExit(2)

keys = {"authorizedRootAccounts", "unauthorizedRootAccounts"}
if not isinstance(data, dict) or set(data) != keys:
    raise SystemExit("uid0_accounts: expected authorizedRootAccounts and unauthorizedRootAccounts arrays")
authorized = data["authorizedRootAccounts"]
unauthorized = data["unauthorizedRootAccounts"]
pattern = re.compile(r"^[a-z_][a-z0-9_-]*[$]?$")
for key, values in (("authorizedRootAccounts", authorized), ("unauthorizedRootAccounts", unauthorized)):
    if not isinstance(values, list) or any(not isinstance(name, str) or not pattern.fullmatch(name) for name in values):
        raise SystemExit(f"uid0_accounts: invalid {key} array")
    if len(values) != len(set(values)):
        raise SystemExit(f"uid0_accounts: duplicate names in {key}")
if "root" not in authorized or "root" in unauthorized or set(authorized) & set(unauthorized):
    raise SystemExit("uid0_accounts: invalid authorized/unauthorized account overlap")

try:
    entries = subprocess.check_output(["getent", "passwd"], text=True)
except subprocess.CalledProcessError as exc:
    raise SystemExit(f"uid0_accounts: getent failed: {exc.returncode}")

unexpected = []
for line in entries.splitlines():
    fields = line.split(":")
    if len(fields) >= 4 and fields[2] == "0" and fields[0] not in authorized:
        unexpected.append(fields[0])
if unexpected:
    print("uid0_accounts: unapproved UID-0 accounts: " + ", ".join(unexpected))
    raise SystemExit(1)
raise SystemExit(0)
PY
