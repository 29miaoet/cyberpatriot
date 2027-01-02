#!/usr/bin/env bash

auto_updates__available="false"
auto_updates__CONFIG='/etc/apt/apt.conf.d/20auto-upgrades'

auto_updates__check() {
  local update_lists unattended
  if [[ ! -f "$auto_updates__CONFIG" ]]; then
    logging__log_err 'Automatic-update configuration file is missing.'
    auto_updates__available="true"
    return 0
  fi

  update_lists="$(grep -Po '(?<=Update-Package-Lists ")[01]' "$auto_updates__CONFIG" 2>>"${logging__ERROR_FILE}" | head -1)"
  unattended="$(grep -Po '(?<=Unattended-Upgrade ")[01]' "$auto_updates__CONFIG" 2>>"${logging__ERROR_FILE}" | head -1)"

  if [[ "$update_lists" != '1' || "$unattended" != '1' ]]; then
    logging__log_err 'Automatic updates are not fully enabled.'
    auto_updates__available="true"
  else
    logging__log_ok 'Automatic updates are enabled.'
    auto_updates__available="false"
  fi
}

auto_updates__fix() {
  [[ "$auto_updates__available" == 'true' ]] || return 0
  sudo apt install -y unattended-upgrades
  sudo debconf-set-selections <<< 'unattended-upgrades unattended-upgrades/enable_auto_updates boolean true'
  auto_updates__available="false"
}
