#!/usr/bin/env bash
set -euo pipefail
command -v lsb_release >/dev/null || { printf 'apt_sources: lsb_release is required\n' >&2; exit 2; }
release_info="$(lsb_release -a 2>/dev/null)" || { printf 'apt_sources: lsb_release -a failed\n' >&2; exit 2; }
distro="$(awk -F: '/^Distributor ID:/ {gsub(/[[:space:]]+/, "", $2); print tolower($2)}' <<< "$release_info")"
case "$distro" in
  ubuntu|debian|linuxmint) ;;
  *) printf 'apt_sources: unsupported distribution: %s\n' "$distro" >&2; exit 2 ;;
esac
CONFIG="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/releases.json"
python3 - "$distro" "$CONFIG" <<'PY'
from pathlib import Path
import json
import re
import sys

distro, config_path = sys.argv[1:]
try:
    with open(config_path, encoding="utf-8") as stream:
        config = json.load(stream)
except (OSError, json.JSONDecodeError) as exc:
    print(f"apt_sources: invalid releases.json: {exc}", file=sys.stderr)
    raise SystemExit(2)

if not isinstance(config, dict) or set(config) != {"ubuntu", "debian", "linuxmint"}:
    raise SystemExit("apt_sources: releases.json must define ubuntu, debian, and linuxmint")

def read_release(entry, required, label):
    if not isinstance(entry, dict) or set(entry) != required:
        raise SystemExit(f"apt_sources: invalid {label} release configuration")
    for field in ("codename", "ubuntu_codename"):
        if field in entry and (
            not isinstance(entry[field], str)
            or not re.fullmatch(r"[a-zA-Z0-9.-]+", entry[field])
        ):
            raise SystemExit(f"apt_sources: invalid {label}.{field}")
    return entry

if distro == "ubuntu":
    entry = read_release(config["ubuntu"], {"codename", "components"}, "ubuntu")
    suites = [entry["codename"], entry["codename"] + "-updates", entry["codename"] + "-security"]
    expected = [
        ("archive.ubuntu.com/ubuntu", suites[0]),
        ("archive.ubuntu.com/ubuntu", suites[1]),
        ("security.ubuntu.com/ubuntu", suites[2]),
    ]
elif distro == "debian":
    entry = read_release(config["debian"], {"codename", "components"}, "debian")
    suites = [entry["codename"], entry["codename"] + "-updates", entry["codename"] + "-security"]
    expected = [
        ("deb.debian.org/debian", suites[0]),
        ("deb.debian.org/debian", suites[1]),
        ("security.debian.org/debian-security", suites[2]),
    ]
else:
    entry = read_release(
        config["linuxmint"],
        {"codename", "ubuntu_codename", "mint_components", "ubuntu_components"},
        "linuxmint",
    )
    mint, ubuntu = entry["codename"], entry["ubuntu_codename"]
    expected = [
        ("packages.linuxmint.com", mint),
        ("archive.ubuntu.com/ubuntu", ubuntu),
        ("archive.ubuntu.com/ubuntu", ubuntu + "-updates"),
        ("security.ubuntu.com/ubuntu", ubuntu + "-security"),
    ]

root = Path("/etc/apt")
paths = [root / "sources.list"]
directory = root / "sources.list.d"
if directory.is_dir():
    paths.extend(sorted(directory.glob("*.list")))
    paths.extend(sorted(directory.glob("*.sources")))

found = set()
for path in paths:
    if not path.is_file():
        continue
    try:
        content = path.read_text(encoding="utf-8")
    except OSError:
        continue
    if path.suffix == ".sources":
        for paragraph in content.split("\n\n"):
            fields = {}
            for line in paragraph.splitlines():
                if not line.strip() or line.lstrip().startswith("#") or ":" not in line:
                    continue
                key, value = line.split(":", 1)
                fields[key.strip().lower()] = value.strip()
            if "deb" in fields.get("types", "").split():
                for uri in fields.get("uris", "").split():
                    for suite in fields.get("suites", "").split():
                        found.add((uri.lower().rstrip("/"), suite))
    else:
        for line in content.splitlines():
            tokens = line.strip().split()
            if not tokens or tokens[0] != "deb":
                continue
            uri_index = next(
                (i for i, token in enumerate(tokens) if token.startswith(("http://", "https://"))),
                None,
            )
            if uri_index is not None and uri_index + 1 < len(tokens):
                found.add((tokens[uri_index].lower().rstrip("/"), tokens[uri_index + 1]))

missing = [
    f"{uri} {suite}"
    for uri, suite in expected
    if not any(uri in actual_uri and actual_suite == suite for actual_uri, actual_suite in found)
]
if missing:
    print("apt_sources: configured historical repositories missing: " + "; ".join(missing))
    raise SystemExit(1)
raise SystemExit(0)
PY
