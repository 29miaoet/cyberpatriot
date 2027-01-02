#!/usr/bin/env bash

password_aging__available="false"
password_aging__CONFIG='/etc/login.defs'

password_aging__check() {
  if grep -Eq '^[[:space:]]*PASS_MAX_DAYS[[:space:]]+90([[:space:]]|$)' "$password_aging__CONFIG" \
    && grep -Eq '^[[:space:]]*PASS_MIN_DAYS[[:space:]]+1([[:space:]]|$)' "$password_aging__CONFIG" \
    && grep -Eq '^[[:space:]]*PASS_WARN_AGE[[:space:]]+14([[:space:]]|$)' "$password_aging__CONFIG"; then
    logging__log_ok 'System password-aging defaults are configured.'
    password_aging__available="false"
  else
    logging__log_err 'System password-aging defaults are not configured as expected.'
    password_aging__available="true"
  fi
}

password_aging__fix() {
  [[ "$password_aging__available" == 'true' ]] || return 0
  sudo sed -i 's/^PASS_MAX_DAYS.*/PASS_MAX_DAYS   90/' "$password_aging__CONFIG"
  sudo sed -i 's/^PASS_MIN_DAYS.*/PASS_MIN_DAYS   1/' "$password_aging__CONFIG"
  sudo sed -i 's/^PASS_WARN_AGE.*/PASS_WARN_AGE   14/' "$password_aging__CONFIG"

  local user
  while IFS=: read -r user _ uid _; do
    if (( uid >= 1000 )); then
      sudo chage --maxdays 90 "$user" >/dev/null
    fi
  done < /etc/passwd
  password_aging__available="false"

  # TODO (major, retained): this migration keeps the legacy policy values;
  # applicability and service-account exclusions need a reviewed policy source.
}
