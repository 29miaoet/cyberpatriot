#!/usr/bin/env bash

apt_updates__available="false"

apt_updates__check() {
  if apt-get -s --just-print upgrade 2>>"${logging__ERROR_FILE}" | grep -q '^Inst '; then
    logging__log_err 'Apt updates are available.'
    apt_updates__available="true"
  else
    logging__log_ok 'Apt updates are installed.'
    apt_updates__available="false"
  fi
}

apt_updates__fix() {
  if [[ "$apt_updates__available" == 'true' ]]; then
    logging__log_warn 'Installing updates; keep the terminal open.'
    sudo DEBIAN_FRONTEND=noninteractive apt-get update
    sudo DEBIAN_FRONTEND=noninteractive apt-get -y dist-upgrade
    sudo DEBIAN_FRONTEND=noninteractive apt-get -y autoremove
    sudo apt-get autoclean
    apt_updates__available="false"
    logging__log_ok 'Apt updates are installed.'
  else
    logging__log_info 'No apt updates are pending.'
  fi
}
