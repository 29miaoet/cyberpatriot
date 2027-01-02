#!/usr/bin/env bash

info__show() {
    local info_file="${HOME}/Desktop/info.txt"
    mkdir -p "${HOME}/Desktop"
    cat >"$info_file" <<'EOF'
# Documentation

Read the project README before making changes.

This auditor has module coverage for:
- APT and Snap package updates
- Root-account password status and PAM password policy
- UFW firewall status
- Shadow and GRUB configuration permissions
- SSH root-login policy
- Candidate media files and applications
- Automatic APT updates
- Kernel parameters and the current shell umask
- Unauthorized users and privileged-group membership
- Passwordless sudo policy
- Candidate services and password-aging defaults
- Configured cleanup candidates

The auditor does not establish whether a candidate file, application, account,
or service is actually unauthorized. Review all candidates against the
CyberPatriot image instructions and trusted allowlists before removal.

Not covered: forensic questions, backdoors, reverse shells, malicious
software analysis, hidden-file manipulation, and image-specific tasks.
EOF
    less "$info_file"
}
