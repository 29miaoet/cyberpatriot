#!/usr/bin/env bash
set -euo pipefail
source ../common.sh
CONFIG="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/rootAccounts.json"
CONFIG_DATA="$(python3 - "$CONFIG" <<'PY'
import json
import re
import subprocess
import sys

try:
    with open(sys.argv[1], encoding="utf-8") as stream:
        data = json.load(stream)
except (OSError, json.JSONDecodeError) as exc:
    raise SystemExit(f"uid0_accounts: invalid root account configuration: {exc}")

keys = {"authorizedRootAccounts", "unauthorizedRootAccounts"}
if not isinstance(data, dict) or set(data) != keys:
    raise SystemExit("uid0_accounts: expected authorizedRootAccounts and unauthorizedRootAccounts arrays")
allowed = data["authorizedRootAccounts"]
unauthorized = data["unauthorizedRootAccounts"]
pattern = re.compile(r"^[a-z_][a-z0-9_-]*[$]?$")
for key, values in (("authorizedRootAccounts", allowed), ("unauthorizedRootAccounts", unauthorized)):
    if not isinstance(values, list) or any(not isinstance(name, str) or not pattern.fullmatch(name) for name in values):
        raise SystemExit(f"uid0_accounts: invalid {key} array")
    if len(values) != len(set(values)):
        raise SystemExit(f"uid0_accounts: duplicate names in {key}")
if "root" not in allowed or "root" in unauthorized or set(allowed) & set(unauthorized):
    raise SystemExit("uid0_accounts: invalid authorized/unauthorized account overlap")

entries = subprocess.check_output(["getent", "passwd"], text=True)
for line in entries.splitlines():
    fields = line.split(":")
    if len(fields) >= 4 and fields[2] == "0" and fields[0] not in allowed:
        print(fields[0])
PY
)" || exit 2
mapfile -t UNAUTHORIZED <<< "$CONFIG_DATA"
if (("${#UNAUTHORIZED[@]}" == 0)) || [[ -z "${UNAUTHORIZED[0]:-}" ]]; then
    printf '%s\n' 'uid0_accounts: no unapproved UID-0 accounts found'
    exit 0
fi
printf '%s\n' 'uid0_accounts: accounts scheduled for removal (home directories will be preserved):'
printf '  %s\n' "${UNAUTHORIZED[@]}"
cp_sim_confirm "Remove these UID-0 accounts while preserving their home directories?" || exit 0
for username in "${UNAUTHORIZED[@]}"; do
    cp_sim_root userdel "$username"
    printf 'uid0_accounts: removed account %s; home directory was not deleted\n' "$username"
done
