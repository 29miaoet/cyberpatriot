apt_updates__available="false"

apt_updates__check() {
    if apt-get -s --just-print upgrade 2>>errors.log | grep -q '^Inst '; then
        log_err "Apt updates are available."
        ((num_risks++))
        apt_updates__available="true"
    else
        log_ok "Apt updates are installed."
    fi
}

apt_updates__fix() {
    if [[ "$apt_updates__available" == "true" ]]; then
        log_warn "Installing updates, this may take a while, please keep the terminal open."
        sudo DEBIAN_FRONTEND=noninteractive apt-get update
        sudo DEBIAN_FRONTEND=noninteractive apt-get -y dist-upgrade
        sudo DEBIAN_FRONTEND=noninteractive apt-get -y autoremove
        sudo apt-get autoclean
        apt_updates__available="false"
        log_ok "Apt updates are installed."
    else
        log_err "No updates to install."
    fi
}
