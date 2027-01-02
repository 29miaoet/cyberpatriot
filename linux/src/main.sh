#!/usr/bin/env bash

set -u
IFS=$'\n\t'

main__SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

main__load_all() {
    main__UTILITIES=(
        logging
        info
        menu
        system_report
        dialogue
    )

    # Load all utilities
    local util
    for util in "${main__UTILITIES[@]}"; do
        source "${main__SCRIPT_DIR}/modules/${main__util}.sh"
    done
    logging__log_ok "All utils loaded."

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

    local mod
    # Load all modules
    for mod in "${main__MODULES[@]}"; do
        source "${main__SCRIPT_DIR}/modules/${main__module}.sh"
    done
    logging__log_ok "All modules loaded."
}

main__run_checks() {
    local mod
    for mod in "${main__MODULES[@]}"; do
        "${mod}__check"
    done
}

main__run_fixes() {
    local mod
    for mod in "${main__MODULES[@]}"; do
        if [[ "${!${mod}__available}" == "true" ]]; then
            "${mod}__fix"
        fi
    done
}

main__mainloop() {
    menu__show
    while true; do
        case "$menu__response" in
        1)
            main__run_checks
            ;;
        2)
            main__run_checks
            dialogue__confirm 'Fix above issues?'
            if [[ "$dialogue__confirm__result" == "true" ]]; then
                main__run_fixes
            fi
            ;;
        3)
            info__show
            ;;
        4)
            break
            ;;
        *)
            printf '\n%s' 'Do not enter gibberish.'
            ;;
        esac
    done
}

main__mainloop

# TODO: Rebuild the application control flow around main__MODULES and the
# handle maps. The legacy menu/scan/fix loop is intentionally not included:
# this change establishes module boundaries and does not claim to be a
# complete, runnable auditor. The former adv_scan() also referenced undefined
# myDict/services variables; that orchestration defect remains for a later PR.
