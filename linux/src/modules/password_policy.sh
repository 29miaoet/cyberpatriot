#!/usr/bin/env bash

password_policy__available="false"
password_policy__minlen_available="false"
password_policy__remember_available="false"
password_policy__nullok_available="false"

password_policy__check() {
  local password_file='/etc/pam.d/common-password'
  local auth_file='/etc/pam.d/common-auth'
  local minlen_value remember_value

  if ! grep -q 'minlen=' "$password_file" 2>>"${logging__ERROR_FILE}"; then
    logging__log_err 'No minimum password length is configured.'
    password_policy__minlen_available="true"
  else
    minlen_value="$(grep -oP '(?<=minlen=)\d+' "$password_file" | head -1)"
    logging__log_ok "Minimum password length is ${minlen_value:-configured}."
    password_policy__minlen_available="false"
  fi

  if ! grep -q 'remember=' "$password_file" 2>>"${logging__ERROR_FILE}"; then
    logging__log_err 'Previous passwords are not configured for reuse prevention.'
    password_policy__remember_available="true"
  else
    remember_value="$(grep -oP '(?<=remember=)\d+' "$password_file" | head -1)"
    logging__log_ok "Password history is configured (remember=${remember_value:-unknown})."
    password_policy__remember_available="false"
  fi

  if grep -Eq 'pam_unix\.so.*nullok' "$auth_file" 2>>"${logging__ERROR_FILE}"; then
    logging__log_err 'Null-password authentication is enabled.'
    password_policy__nullok_available="true"
  else
    logging__log_ok 'Null-password authentication is not enabled.'
    password_policy__nullok_available="false"
  fi

  if [[ "$password_policy__minlen_available" == 'true' ||
        "$password_policy__remember_available" == 'true' ||
        "$password_policy__nullok_available" == 'true' ]]; then
    password_policy__available="true"
  else
    password_policy__available="false"
  fi
}

password_policy__fix() {
  [[ "$password_policy__available" == 'true' ]] || return 0

  if [[ "$password_policy__minlen_available" == 'true' ]]; then
    sudo sed -i 's/pam_unix.so/& minlen=10/' /etc/pam.d/common-password
  fi
  if [[ "$password_policy__remember_available" == 'true' ]]; then
    sudo sed -i 's/pam_unix.so/& remember=3/' /etc/pam.d/common-password
  fi
  if [[ "$password_policy__nullok_available" == 'true' ]]; then
    sudo sed -i 's/nullok//g' /etc/pam.d/common-auth
  fi

  password_policy__available="false"
  password_policy__minlen_available="false"
  password_policy__remember_available="false"
  password_policy__nullok_available="false"
}
