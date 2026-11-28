#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
CONFIG="$SCRIPT_DIR/rootAccounts.json"

python3 - "$CONFIG" <<'PY' > /tmp/cp-sim-root-accounts.$$
import json
import re
import sys

try:
    with open(sys.argv[1], encoding="utf-8") as stream:
        data = json.load(stream)
except (OSError, json.JSONDecodeError) as exc:
    raise SystemExit(f"uid0_accounts: invalid rootAccounts.json: {exc}")

keys = {"authorizedRootAccounts", "unauthorizedRootAccounts"}
if not isinstance(data, dict) or set(data) != keys:
    raise SystemExit("uid0_accounts: rootAccounts.json must contain authorizedRootAccounts and unauthorizedRootAccounts")

pattern = re.compile(r"^[a-z_][a-z0-9_-]*[$]?$")
authorized = data["authorizedRootAccounts"]
unauthorized = data["unauthorizedRootAccounts"]
for key, values in (( "authorizedRootAccounts", authorized), ("unauthorizedRootAccounts", unauthorized)):
    if not isinstance(values, list) or any(not isinstance(name, str) or not pattern.fullmatch(name) for name in values):
        raise SystemExit(f"uid0_accounts: invalid {key} array")
    if len(values) != len(set(values)):
        raise SystemExit(f"uid0_accounts: duplicate names in {key}")
if "root" not in authorized or "root" in unauthorized:
    raise SystemExit("uid0_accounts: root must be authorized and cannot be listed as unauthorized")
if set(authorized) & set(unauthorized):
    raise SystemExit("uid0_accounts: an account cannot be both authorized and unauthorized")
for name in unauthorized:
    print(name)
PY

ACCOUNT_LIST="/tmp/cp-sim-root-accounts.$$"
mv /tmp/cp-sim-root-accounts.$$ "$ACCOUNT_LIST"
trap 'rm -f "$ACCOUNT_LIST"' EXIT

run_privileged() {
    if [[ "$EUID" -eq 0 ]]; then
        "$@"
    else
        sudo "$@"
    fi
}

while IFS= read -r username; do
    [[ -n "$username" ]] || continue
    if getent passwd "$username" >/dev/null; then
        current_uid="$(getent passwd "$username" | cut -d: -f3)"
        if [[ "$current_uid" != 0 ]]; then
            printf 'uid0_accounts: configured practice account %s already exists with UID %s; refusing to change an existing account\n' "$username" "$current_uid" >&2
            exit 1
        fi
        printf 'uid0_accounts: practice account %s already has UID 0\n' "$username"
        continue
    fi

    run_privileged useradd --uid 0 --non-unique --gid 0 --no-create-home --shell /usr/sbin/nologin "$username"
    run_privileged passwd --lock "$username" >/dev/null
    if [[ "$(getent passwd "$username" | cut -d: -f3)" != 0 ]]; then
        printf 'uid0_accounts: failed to verify UID 0 for %s\n' "$username" >&2
        exit 1
    fi
    printf 'uid0_accounts: created configured practice account %s with UID 0 and a locked password\n' "$username"
done < "$ACCOUNT_LIST"
