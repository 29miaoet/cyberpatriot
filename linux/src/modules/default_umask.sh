#!/usr/bin/env bash

default_umask__available="false"

default_umask__check() {
  local current_umask
  current_umask="$(umask)"
  if [[ "$current_umask" != '0027' && "$current_umask" != '0077' ]]; then
    logging__log_err 'The current shell umask is not 0027 or 0077.'
    default_umask__available="true"
  else
    logging__log_ok 'The current shell umask is secure.'
    default_umask__available="false"
  fi
}

default_umask__fix() {
  [[ "$default_umask__available" == 'true' ]] || return 0
  umask 0027
  default_umask__available="false"
  # TODO (major, retained): umask changes only this process and its children;
  # it does not persistently configure system-wide defaults for future logins.
}
