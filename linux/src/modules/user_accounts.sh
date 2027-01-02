#!/usr/bin/env bash

user_accounts__available="false"
user_accounts__unauthorized_users=()
user_accounts__unauthorized_admins=()
user_accounts__unauthorized_sudoers=()
user_accounts__AUTHORIZED_USERS_FILE='authorized_users.txt'
user_accounts__AUTHORIZED_ADMINS_FILE='authorized_admins.txt'

user_accounts__check() {
  user_accounts__unauthorized_users=()
  user_accounts__unauthorized_admins=()
  user_accounts__unauthorized_sudoers=()

  if [[ ! -f "$user_accounts__AUTHORIZED_USERS_FILE" || ! -f "$user_accounts__AUTHORIZED_ADMINS_FILE" ]]; then
    logging__log_warn 'Authorized-user/admin allowlists are missing; account checks were skipped.'
    user_accounts__available="false"
    return 1
  fi

  mapfile -t user_accounts__unauthorized_users < <(
    awk -F: '$3 >= 1000 && $3 < 60000 { print $1 }' /etc/passwd \
      | grep -Fxv -f "$user_accounts__AUTHORIZED_USERS_FILE"
  )
  mapfile -t user_accounts__unauthorized_admins < <(
    getent group adm | cut -d: -f4 | tr ',' '\n' \
      | grep -v '^$' | sort -u \
      | grep -Fxv -f "$user_accounts__AUTHORIZED_ADMINS_FILE"
  )
  mapfile -t user_accounts__unauthorized_sudoers < <(
    getent group sudo | cut -d: -f4 | tr ',' '\n' \
      | grep -v '^$' | sort -u \
      | grep -Fxv -f "$user_accounts__AUTHORIZED_ADMINS_FILE"
  )

  if (( ${#user_accounts__unauthorized_users[@]} > 0 )); then
    logging__log_err "Unauthorized users detected: ${user_accounts__unauthorized_users[*]}"
  else
    logging__log_ok 'No unauthorized human users detected.'
  fi
  if (( ${#user_accounts__unauthorized_admins[@]} > 0 )); then
    logging__log_err "Unauthorized adm-group members detected: ${user_accounts__unauthorized_admins[*]}"
  else
    logging__log_ok 'No unauthorized adm-group members detected.'
  fi
  if (( ${#user_accounts__unauthorized_sudoers[@]} > 0 )); then
    logging__log_err "Unauthorized sudo-group members detected: ${user_accounts__unauthorized_sudoers[*]}"
  else
    logging__log_ok 'No unauthorized sudo-group members detected.'
  fi

  if (( ${#user_accounts__unauthorized_users[@]} > 0 ||
        ${#user_accounts__unauthorized_admins[@]} > 0 ||
        ${#user_accounts__unauthorized_sudoers[@]} > 0 )); then
    user_accounts__available="true"
  else
    user_accounts__available="false"
  fi

  # TODO (major, retained): getent group lists supplementary members only;
  # primary-group membership and nested identity sources need separate review.
}

user_accounts__fix() {
  [[ "$user_accounts__available" == 'true' ]] || return 0

  local user admin sudoer
  for user in "${user_accounts__unauthorized_users[@]}"; do
    if logging__confirm "Remove unauthorized user ${user}?"; then
      sudo deluser "$user"
    fi
  done
  for admin in "${user_accounts__unauthorized_admins[@]}"; do
    if logging__confirm "Remove ${admin} from the adm group?"; then
      sudo deluser "$admin" adm
    fi
  done
  for sudoer in "${user_accounts__unauthorized_sudoers[@]}"; do
    if logging__confirm "Remove ${sudoer} from the sudo group?"; then
      sudo deluser "$sudoer" sudo
    fi
  done
  user_accounts__available="false"

  # The legacy code also changed every UID<1000 account's shell to nologin
  # without first checking its role. That broad mutation is intentionally not
  # carried out here; classify service accounts before implementing it.
}
