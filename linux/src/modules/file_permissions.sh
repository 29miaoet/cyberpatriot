#!/usr/bin/env bash

file_permissions__available="false"
file_permissions__shadow_available="false"
file_permissions__grub_available="false"
file_permissions__GRUB_CONFIG='/boot/grub/grub.cfg'

file_permissions__check() {
  local shadow_mode
  if [[ -e /etc/shadow ]]; then
    shadow_mode="$(stat -c '%a' /etc/shadow 2>>"${logging__ERROR_FILE}")"
    if [[ "$shadow_mode" != '640' && "$shadow_mode" != '600' ]]; then
      logging__log_err 'Insecure permissions on /etc/shadow.'
      file_permissions__shadow_available="true"
    else
      logging__log_ok 'Permissions on /etc/shadow are secure.'
      file_permissions__shadow_available="false"
    fi
  else
    logging__log_warn '/etc/shadow is missing; skipping its permission check.'
  fi

  if [[ -e "$file_permissions__GRUB_CONFIG" ]]; then
    local grub_mode
    grub_mode="$(stat -c '%a' "$file_permissions__GRUB_CONFIG" 2>>"${logging__ERROR_FILE}")"
    if [[ "$grub_mode" != '600' ]]; then
      logging__log_err 'Insecure permissions on the GRUB configuration file.'
      file_permissions__grub_available="true"
    else
      logging__log_ok 'Permissions on the GRUB configuration file are secure.'
      file_permissions__grub_available="false"
    fi
  else
    logging__log_warn 'GRUB configuration is missing; skipping its permission check.'
  fi

  if [[ "$file_permissions__shadow_available" == 'true' ||
        "$file_permissions__grub_available" == 'true' ]]; then
    file_permissions__available="true"
  else
    file_permissions__available="false"
  fi
}

file_permissions__fix() {
  [[ "$file_permissions__available" == 'true' ]] || return 0
  if [[ "$file_permissions__shadow_available" == 'true' ]]; then
    sudo chmod 640 /etc/shadow
  fi
  if [[ "$file_permissions__grub_available" == 'true' ]]; then
    # Corrected the legacy path typo (/etc/boot/grub/grub.cfg).
    sudo chmod 600 "$file_permissions__GRUB_CONFIG"
  fi
  file_permissions__available="false"
  file_permissions__shadow_available="false"
  file_permissions__grub_available="false"
}
