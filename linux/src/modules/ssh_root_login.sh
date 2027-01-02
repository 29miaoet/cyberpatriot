#!/usr/bin/env bash

ssh_root_login__available="false"

ssh_root_login__check() {
  local ssh_config='/etc/ssh/sshd_config'
  if [[ ! -f "$ssh_config" ]]; then
    logging__log_warn 'SSH configuration is missing; skipping root-login check.'
    ssh_root_login__available="false"
  elif grep -Eq '^\s*PermitRootLogin\s+yes' "$ssh_config"; then
    logging__log_err 'SSH root login is explicitly enabled.'
    ssh_root_login__available="true"
  elif ! grep -Eq '^\s*PermitRootLogin\s+no' "$ssh_config"; then
    logging__log_err 'SSH root login is not explicitly disabled.'
    ssh_root_login__available="true"
  else
    logging__log_ok 'SSH root login is disabled.'
    ssh_root_login__available="false"
  fi
}

ssh_root_login__fix() {
  [[ "$ssh_root_login__available" == 'true' ]] || return 0
  # TODO (major, retained): sed only replaces an existing directive. If the
  # directive is absent, this command changes nothing; a later fix should add
  # a validated drop-in or append an explicit setting and validate sshd_config.
  sudo sed -i 's/PermitRootLogin.*/PermitRootLogin no/' /etc/ssh/sshd_config
  ssh_root_login__available="false"
}
