#!/usr/bin/env bash

suspicious_services__available="false"
suspicious_services__detected=()
suspicious_services__PATTERN='nginx|apache|apache2|ssh|vsftpd|mysql|postgres|squid|mariadb|haproxy|dovecot|wireshark|aisleriot|sol'

suspicious_services__check() {
  suspicious_services__detected=()
  mapfile -t suspicious_services__detected < <(
    systemctl list-units --type=service --state=running --no-legend 2>>"${logging__ERROR_FILE}" \
      | grep -Eo "$suspicious_services__PATTERN" | sort -u
  )

  if (( ${#suspicious_services__detected[@]} > 0 )); then
    logging__log_warn "Services need review: ${suspicious_services__detected[*]}"
    suspicious_services__available="true"
  else
    logging__log_ok 'No services matched the legacy review pattern.'
    suspicious_services__available="false"
  fi

  # TODO (major, retained): the original code assigned service-name text to
  # risks[services] and evaluated it arithmetically. This was not a valid
  # boolean test. The pattern is also not an authorization baseline.
}

suspicious_services__fix() {
  [[ "$suspicious_services__available" == 'true' ]] || return 0

  local service
  for service in "${suspicious_services__detected[@]}"; do
    # TODO: service names are review candidates, not proof of compromise.
    if logging__confirm "Disable candidate service ${service}?"; then
      sudo systemctl disable --now "$service"
    fi
  done
  suspicious_services__available="false"
}
