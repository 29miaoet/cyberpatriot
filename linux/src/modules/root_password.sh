#!/usr/bin/env bash

root_password__available="false"

root_password__check() {
  if sudo passwd -S root 2>>"${logging__ERROR_FILE}" | grep -q 'NP'; then
    logging__log_err 'The root account has no password set.'
    root_password__available="true"
  elif [[ -z "$(sudo getent passwd root | cut -d: -f2)" ]]; then
    # TODO (major, retained): getent passwd normally returns 'x' in field 2;
    # this does not inspect the shadow hash and cannot reliably detect blank passwords.
    logging__log_err 'The root password may be blank; verify /etc/shadow manually.'
    root_password__available="true"
  else
    logging__log_ok 'The root account has a password entry.'
    root_password__available="false"
  fi
}

root_password__fix() {
  if [[ "$root_password__available" == 'true' ]]; then
    # Legacy behavior retained: this locks root rather than assigning a password.
    sudo passwd -l root
    root_password__available="false"
  fi
}
