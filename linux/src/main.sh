#!/usr/bin/env bash

# Module registry only. The interactive runtime is intentionally not restored
# in this refactor; this file records module imports and callable handles.
set -u
IFS=$'\n\t'

main__SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

# Shared helpers must be loaded before modules that use the logging API.
source "${main__SCRIPT_DIR}/modules/logging.sh"
source "${main__SCRIPT_DIR}/modules/info.sh"
source "${main__SCRIPT_DIR}/modules/menu.sh"
source "${main__SCRIPT_DIR}/modules/system_report.sh"

# Security module registry. Keep this list in sync with the handle maps below.
main__MODULES=(
  apt_updates
  snap_updates
  root_password
  password_policy
  firewall
  file_permissions
  ssh_root_login
  unauthorized_media
  unauthorized_apps
  auto_updates
  kernel_parameters
  default_umask
  user_accounts
  sudo_policy
  suspicious_services
  password_aging
  cleanup
)

for main__module in "${main__MODULES[@]}"; do
  source "${main__SCRIPT_DIR}/modules/${main__module}.sh"
done

# Stable handles for the future scan/repair orchestration layer.
declare -Ag main__AVAILABLE_HANDLES=(
  [apt_updates]=apt_updates__available
  [snap_updates]=snap_updates__available
  [root_password]=root_password__available
  [password_policy]=password_policy__available
  [firewall]=firewall__available
  [file_permissions]=file_permissions__available
  [ssh_root_login]=ssh_root_login__available
  [unauthorized_media]=unauthorized_media__available
  [unauthorized_apps]=unauthorized_apps__available
  [auto_updates]=auto_updates__available
  [kernel_parameters]=kernel_parameters__available
  [default_umask]=default_umask__available
  [user_accounts]=user_accounts__available
  [sudo_policy]=sudo_policy__available
  [suspicious_services]=suspicious_services__available
  [password_aging]=password_aging__available
  [cleanup]=cleanup__available
)

declare -Ag main__CHECK_HANDLES=(
  [apt_updates]=apt_updates__check
  [snap_updates]=snap_updates__check
  [root_password]=root_password__check
  [password_policy]=password_policy__check
  [firewall]=firewall__check
  [file_permissions]=file_permissions__check
  [ssh_root_login]=ssh_root_login__check
  [unauthorized_media]=unauthorized_media__check
  [unauthorized_apps]=unauthorized_apps__check
  [auto_updates]=auto_updates__check
  [kernel_parameters]=kernel_parameters__check
  [default_umask]=default_umask__check
  [user_accounts]=user_accounts__check
  [sudo_policy]=sudo_policy__check
  [suspicious_services]=suspicious_services__check
  [password_aging]=password_aging__check
  [cleanup]=cleanup__check
)

declare -Ag main__FIX_HANDLES=(
  [apt_updates]=apt_updates__fix
  [snap_updates]=snap_updates__fix
  [root_password]=root_password__fix
  [password_policy]=password_policy__fix
  [firewall]=firewall__fix
  [file_permissions]=file_permissions__fix
  [ssh_root_login]=ssh_root_login__fix
  [unauthorized_media]=unauthorized_media__fix
  [unauthorized_apps]=unauthorized_apps__fix
  [auto_updates]=auto_updates__fix
  [kernel_parameters]=kernel_parameters__fix
  [default_umask]=default_umask__fix
  [user_accounts]=user_accounts__fix
  [sudo_policy]=sudo_policy__fix
  [suspicious_services]=suspicious_services__fix
  [password_aging]=password_aging__fix
  [cleanup]=cleanup__fix
)

# Non-security UI/reporting handles remain separate from security modules.
declare -Ag main__UTILITY_HANDLES=(
  [show_info]=info__show
  [show_menu]=menu__show
  [show_report]=system_report__show
)

# TODO: Rebuild the application control flow around main__MODULES and the
# handle maps. The legacy menu/scan/fix loop is intentionally not included:
# this change establishes module boundaries and does not claim to be a
# complete, runnable auditor. The former adv_scan() also referenced undefined
# myDict/services variables; that orchestration defect remains for a later PR.
