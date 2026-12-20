#!/usr/bin/env bash

# Use this script to set password policies for individual users, this is not tested, please be careful.
set -euo pipefail

# Password aging policy (days)
MIN_DAYS=2
MAX_DAYS=90
WARN_DAYS=7
INACTIVE_DAYS=30

# Optional absolute account expiration date.
# Leave empty to preserve existing expiration dates.
ACCOUNT_EXPIRE_DATE=""

if (( EUID != 0 )); then
    echo "Error: Run this script as root or with sudo." >&2
    exit 1
fi

if ! command -v chage >/dev/null 2>&1; then
    echo "Error: chage is not installed." >&2
    exit 1
fi

# Read the distribution's minimum regular-user UID.
UID_MIN=$(awk '$1 == "UID_MIN" { print $2; exit }' /etc/login.defs)
UID_MIN=${UID_MIN:-1000}

users=()

# Enumerate local interactive accounts.
while IFS=: read -r username _ uid _ _ _ shell; do
    [[ "$uid" =~ ^[0-9]+$ ]] || continue
    (( uid >= UID_MIN )) || continue

    case "$shell" in
        */nologin|*/false|"") continue ;;
    esac

    users+=("$username")
done < /etc/passwd

if (( ${#users[@]} == 0 )); then
    echo "No eligible user accounts found."
    exit 0
fi

echo "Accounts to configure:"
printf '  %s\n' "${users[@]}"

echo
echo "Password aging policy:"
echo "  Minimum:   $MIN_DAYS days"
echo "  Maximum:   $MAX_DAYS days"
echo "  Warning:   $WARN_DAYS days"
echo "  Inactive:  $INACTIVE_DAYS days"

read -r -p "Apply these settings? [y/N] " answer

if [[ ! "$answer" =~ ^[Yy]$ ]]; then
    echo "Cancelled."
    exit 0
fi

for username in "${users[@]}"; do
    echo "Configuring $username..."

    chage \
        --mindays "$MIN_DAYS" \
        --maxdays "$MAX_DAYS" \
        --warndays "$WARN_DAYS" \
        --inactive "$INACTIVE_DAYS" \
        "$username"

    if [[ -n "$ACCOUNT_EXPIRE_DATE" ]]; then
        chage --expiredate "$ACCOUNT_EXPIRE_DATE" "$username"
    fi
done

echo
echo "Configuration complete."
echo

for username in "${users[@]}"; do
    echo "=== $username ==="
    chage -l "$username"
    echo
done

