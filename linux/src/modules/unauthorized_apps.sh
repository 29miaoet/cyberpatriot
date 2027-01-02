#!/usr/bin/env bash

unauthorized_apps__available="false"
unauthorized_apps__packages=()
unauthorized_apps__PATTERN='ophcrack|wireshark|doona|xprobe|aisleriot|zangband'

unauthorized_apps__check() {
  unauthorized_apps__packages=()
  mapfile -t unauthorized_apps__packages < <(
    apt list --installed 2>/dev/null | grep -Eo "$unauthorized_apps__PATTERN" | sort -u
  )

  if (( ${#unauthorized_apps__packages[@]} > 0 )); then
    logging__log_warn 'Potentially unauthorized applications are installed; review the package list.'
    unauthorized_apps__available="true"
  else
    logging__log_ok 'No packages from the configured unauthorized-app list were found.'
    unauthorized_apps__available="false"
  fi
}

unauthorized_apps__fix() {
  [[ "$unauthorized_apps__available" == 'true' ]] || return 0

  local package
  for package in "${unauthorized_apps__packages[@]}"; do
    if logging__confirm "Purge candidate package ${package}?"; then
      sudo apt purge -y "$package"
      sudo apt autoremove -y
    fi
  done
  unauthorized_apps__available="false"
}
