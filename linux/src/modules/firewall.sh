#!/usr/bin/env bash

firewall__available="false"

firewall__check() {
  if ! command -v ufw >/dev/null 2>&1; then
    logging__log_warn 'UFW is not installed; firewall status was not assessed.'
    firewall__available="false"
  elif sudo ufw status 2>>"${logging__ERROR_FILE}" | grep -q 'Status: inactive'; then
    logging__log_err 'UFW firewall is inactive.'
    firewall__available="true"
  else
    logging__log_ok 'UFW firewall is active.'
    firewall__available="false"
  fi
}

firewall__fix() {
  if [[ "$firewall__available" == 'true' ]]; then
    sudo ufw enable
    firewall__available="false"
  fi
}
