#!/usr/bin/env bash
set -euo pipefail
source ../common.sh
command -v lsb_release >/dev/null || { printf 'apt_sources: install lsb-release first\n' >&2; exit 2; }
command -v apt-get >/dev/null || exit 2

release_info="$(lsb_release -a 2>/dev/null)" || { printf 'apt_sources: lsb_release -a failed\n' >&2; exit 2; }
distro="$(awk -F: '/^Distributor ID:/ {gsub(/[[:space:]]+/, "", $2); print tolower($2)}' <<< "$release_info")"
case "$distro" in
  ubuntu|debian|linuxmint) ;;
  *) printf 'apt_sources: unsupported distribution ID: %s\n' "$distro" >&2; exit 2 ;;
esac

CONFIG="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/releases.json"
lines="$(python3 - "$distro" "$CONFIG" <<'PY'
import json
import re
import sys

distro, path = sys.argv[1:]
try:
    with open(path, encoding="utf-8") as stream:
        config = json.load(stream)
except (OSError, json.JSONDecodeError) as exc:
    raise SystemExit(f"apt_sources: invalid releases.json: {exc}")

if not isinstance(config, dict) or set(config) != {"ubuntu", "debian", "linuxmint"}:
    raise SystemExit("apt_sources: releases.json must define ubuntu, debian, and linuxmint")

def codename(value, field):
    if not isinstance(value, str) or not re.fullmatch(r"[a-zA-Z0-9.-]+", value):
        raise SystemExit(f"apt_sources: invalid {field} in releases.json")
    return value

def components(value, field):
    if not isinstance(value, list) or not value or any(
        not isinstance(item, str) or not re.fullmatch(r"[a-z][a-z0-9-]*", item)
        for item in value
    ) or len(value) != len(set(value)):
        raise SystemExit(f"apt_sources: invalid {field} in releases.json")
    return " ".join(value)

if distro in ("ubuntu", "debian"):
    entry = config[distro]
    if not isinstance(entry, dict) or set(entry) != {"codename", "components"}:
        raise SystemExit(f"apt_sources: invalid {distro} release configuration")
    suite = codename(entry["codename"], f"{distro}.codename")
    comps = components(entry["components"], f"{distro}.components")
    if distro == "ubuntu":
        lines = [
            f"deb http://archive.ubuntu.com/ubuntu {suite} {comps}",
            f"deb http://archive.ubuntu.com/ubuntu {suite}-updates {comps}",
            f"deb http://security.ubuntu.com/ubuntu {suite}-security {comps}",
        ]
    else:
        lines = [
            f"deb http://deb.debian.org/debian {suite} {comps}",
            f"deb http://deb.debian.org/debian {suite}-updates {comps}",
            f"deb http://security.debian.org/debian-security {suite}-security {comps}",
        ]
else:
    entry = config["linuxmint"]
    required = {"codename", "ubuntu_codename", "mint_components", "ubuntu_components"}
    if not isinstance(entry, dict) or set(entry) != required:
        raise SystemExit("apt_sources: invalid linuxmint release configuration")
    mint = codename(entry["codename"], "linuxmint.codename")
    ubuntu = codename(entry["ubuntu_codename"], "linuxmint.ubuntu_codename")
    mint_comps = components(entry["mint_components"], "linuxmint.mint_components")
    ubuntu_comps = components(entry["ubuntu_components"], "linuxmint.ubuntu_components")
    lines = [
        f"deb http://packages.linuxmint.com {mint} {mint_comps}",
        f"deb http://archive.ubuntu.com/ubuntu {ubuntu} {ubuntu_comps}",
        f"deb http://archive.ubuntu.com/ubuntu {ubuntu}-updates {ubuntu_comps}",
        f"deb http://security.ubuntu.com/ubuntu {ubuntu}-security {ubuntu_comps}",
    ]

print("\n".join(lines))
PY
)" || exit 2

target=/etc/apt/sources.list.d/00-cp-sim-official.list
printf 'The following configured historical repository entries will be written to %s:\n\n%s\n\n' "$target" "$lines"
printf 'Release targets are read from %s. Existing source files and third-party repositories will be left untouched.\n' "$CONFIG"
cp_sim_confirm "Add/update the cp-sim managed official APT source list for $distro using its configured historical release." || exit 0

backup="$(mktemp)"
had_previous=0
if [[ -f "$target" ]]; then
  cp_sim_root cp -p "$target" "$backup"
  had_previous=1
fi
if ! printf '%s\n' "$lines" | cp_sim_write_root_file "$target" 644; then
  rm -f "$backup"
  exit 1
fi
if ! cp_sim_root apt-get update; then
  printf 'apt_sources: apt-get update failed; restoring previous managed source file\n' >&2
  if [[ "$had_previous" -eq 1 ]]; then
    cp_sim_root cp -p "$backup" "$target"
  else
    cp_sim_root rm -f "$target"
  fi
  rm -f "$backup"
  exit 1
fi
rm -f "$backup"
printf 'apt_sources: configured historical official repository entries updated; existing third-party sources were preserved\n'
