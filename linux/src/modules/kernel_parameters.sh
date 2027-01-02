#!/usr/bin/env bash

kernel_parameters__available="false"
kernel_parameters__tcp_syncookies_available="false"
kernel_parameters__aslr_available="false"
kernel_parameters__ipv4_forward_available="false"
kernel_parameters__CONFIG='/etc/sysctl.conf'

kernel_parameters__check() {
  [[ -f "$kernel_parameters__CONFIG" ]] || {
    logging__log_warn 'sysctl.conf is missing; skipping kernel-parameter checks.'
    kernel_parameters__available="false"
    return 0
  }

  if grep -Eq '^[[:space:]]*net\.ipv4\.tcp_syncookies[[:space:]]*=[[:space:]]*1([[:space:]]|$)' "$kernel_parameters__CONFIG"; then
    logging__log_ok 'IPv4 TCP SYN cookies are enabled.'
    kernel_parameters__tcp_syncookies_available="false"
  else
    logging__log_err 'IPv4 TCP SYN cookies are not explicitly enabled.'
    kernel_parameters__tcp_syncookies_available="true"
  fi

  if grep -Eq '^[[:space:]]*kernel\.randomize_va_space[[:space:]]*=[[:space:]]*2([[:space:]]|$)' "$kernel_parameters__CONFIG"; then
    logging__log_ok 'Address-space layout randomization is enabled.'
    kernel_parameters__aslr_available="false"
  else
    logging__log_err 'Address-space layout randomization is not set to 2.'
    kernel_parameters__aslr_available="true"
  fi

  if grep -Eq '^[[:space:]]*net\.ipv4\.ip_forward[[:space:]]*=[[:space:]]*0([[:space:]]|$)' "$kernel_parameters__CONFIG"; then
    logging__log_ok 'IPv4 forwarding is disabled.'
    kernel_parameters__ipv4_forward_available="false"
  else
    logging__log_err 'IPv4 forwarding is not explicitly disabled.'
    kernel_parameters__ipv4_forward_available="true"
  fi

  if [[ "$kernel_parameters__tcp_syncookies_available" == 'true' ||
        "$kernel_parameters__aslr_available" == 'true' ||
        "$kernel_parameters__ipv4_forward_available" == 'true' ]]; then
    kernel_parameters__available="true"
  else
    kernel_parameters__available="false"
  fi
}

kernel_parameters__fix() {
  [[ "$kernel_parameters__available" == 'true' ]] || return 0

  # TODO (major, retained): these sed substitutions update existing keys only;
  # missing keys are not appended. The later orchestration should validate the
  # resulting effective values with sysctl before clearing the module state.
  if [[ "$kernel_parameters__tcp_syncookies_available" == 'true' ]]; then
    sudo sed -i 's/net\.ipv4\.tcp_syncookies[[:space:]]*=.*/net.ipv4.tcp_syncookies=1/' "$kernel_parameters__CONFIG"
  fi
  if [[ "$kernel_parameters__aslr_available" == 'true' ]]; then
    sudo sed -i 's/kernel\.randomize_va_space[[:space:]]*=.*/kernel.randomize_va_space=2/' "$kernel_parameters__CONFIG"
  fi
  if [[ "$kernel_parameters__ipv4_forward_available" == 'true' ]]; then
    sudo sed -i 's/net\.ipv4\.ip_forward[[:space:]]*=.*/net.ipv4.ip_forward=0/' "$kernel_parameters__CONFIG"
  fi
  sudo sysctl -p
  kernel_parameters__available="false"
}
