#!/usr/bin/env bash
set -euo pipefail

MODULE_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
APPLICATIONS_FILE="$MODULE_DIR/../applications/applications.json"
SERVICES_FILE="$MODULE_DIR/../services/services.json"

for file in "$APPLICATIONS_FILE" "$SERVICES_FILE"; do
    if [[ ! -r "$file" ]]; then
        printf 'apt_updates: cannot read authorized package configuration: %s\n' "$file" >&2
        exit 2
    fi
done

CONFIG="$(python3 - "$APPLICATIONS_FILE" "$SERVICES_FILE" <<'PY'
import json
import re
import sys

application_path, service_path = sys.argv[1:]
try:
    with open(application_path, encoding="utf-8") as stream:
        applications = json.load(stream)
    with open(service_path, encoding="utf-8") as stream:
        services = json.load(stream)
except (OSError, json.JSONDecodeError) as exc:
    raise SystemExit(f"apt_updates: invalid application/service configuration: {exc}")

if not isinstance(applications, dict) or set(applications) != {"authorizedApplications", "unauthorizedApplications"}:
    raise SystemExit("apt_updates: applications.json must contain exactly the two application arrays")
if not isinstance(services, dict) or set(services) != {"authorizedServices", "unauthorizedServices"}:
    raise SystemExit("apt_updates: services.json must contain exactly the two service arrays")

service_packages = {
    "ssh": "openssh-server",
    "vsftpd": "vsftpd",
    "postfix": "postfix",
    "apache2": "apache2",
}
packages = applications["authorizedApplications"]
service_names = services["authorizedServices"]
if not isinstance(packages, list) or any(not isinstance(x, str) or not re.fullmatch(r"[a-z0-9][a-z0-9+.-]*", x) for x in packages):
    raise SystemExit("apt_updates: authorizedApplications contains an invalid package name")
if not isinstance(service_names, list) or any(not isinstance(x, str) or x not in service_packages for x in service_names):
    raise SystemExit("apt_updates: authorizedServices contains an unsupported service")
if len(packages) != len(set(packages)) or len(service_names) != len(set(service_names)):
    raise SystemExit("apt_updates: authorized package/service arrays must not contain duplicates")

for package in packages + [service_packages[name] for name in service_names]:
    print(package)
PY
)" || exit 2

TARGET_PACKAGES=()
if [[ -n "$CONFIG" ]]; then
    mapfile -t TARGET_PACKAGES <<< "$CONFIG"
fi

if ! command -v apt-get >/dev/null || ! command -v apt-cache >/dev/null || ! command -v dpkg >/dev/null; then
    printf 'apt_updates: required APT tools are unavailable\n' >&2
    exit 2
fi

source "$MODULE_DIR/../common.sh"
cp_sim_root apt-get update

downgraded=0
skipped=0
for package in "${TARGET_PACKAGES[@]}"; do
    status="$(dpkg-query -W -f='${db:Status-Status}' "$package" 2>/dev/null || true)"
    if [[ "$status" != installed ]]; then
        printf 'apt_updates: skipping %s because it is not installed\n' "$package"
        ((skipped += 1))
        continue
    fi

    candidate="$(apt-cache policy "$package" | awk '/Candidate:/ { print $2; exit }')"
    if [[ -z "$candidate" || "$candidate" == "(none)" ]]; then
        printf 'apt_updates: no repository candidate is available for %s\n' "$package"
        ((skipped += 1))
        continue
    fi

    older=""
    while IFS= read -r version; do
        [[ -n "$version" ]] || continue
        if dpkg --compare-versions "$version" lt "$candidate"; then
            older="$version"
            break
        fi
    done < <(apt-cache madison "$package" | awk -F ' \| ' '{ gsub(/^[[:space:]]+|[[:space:]]+$/, "", $2); print $2 }')

    if [[ -z "$older" ]]; then
        printf 'apt_updates: no older repository version is available for %s (candidate %s)\n' "$package" "$candidate"
        ((skipped += 1))
        continue
    fi

    printf 'apt_updates: installing older practice version of %s: %s (candidate: %s)\n' "$package" "$older" "$candidate"
    cp_sim_root apt-get install --yes --allow-downgrades --no-install-recommends "$package=$older"
    ((downgraded += 1))
done

if ((downgraded == 0)); then
    printf 'apt_updates: no authorized installed package could be downgraded; check repository version availability\n' >&2
    exit 1
fi

printf 'apt_updates: downgraded %d authorized package(s); skipped %d\n' "$downgraded" "$skipped"
printf 'apt_updates: the detector will now monitor the system for available upgrades\n'
