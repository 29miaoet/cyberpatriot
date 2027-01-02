#!/usr/bin/env bash

snap_updates__available="false"

snap_updates__check() {
  if ! command -v snap >/dev/null 2>&1; then
    logging__log_warn 'Snap is not installed; skipping Snap update check.'
    snap_updates__available="false"
    return 0
  fi

  if [[ -n "$(snap refresh --list 2>>"${logging__ERROR_FILE}")" ]]; then
    logging__log_err 'Snap updates are available.'
    snap_updates__available="true"
  else
    logging__log_ok 'Snap updates are installed.'
    snap_updates__available="false"
  fi
}

snap_updates__fix() {
  if [[ "$snap_updates__available" == 'true' ]]; then
    sudo snap refresh
    snap_updates__available="false"
    logging__log_ok 'Snap updates are installed.'
  else
    logging__log_info 'No Snap updates are pending.'
  fi
}
