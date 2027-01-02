#!/usr/bin/env bash

menu__response=''

menu__show() {
    printf '%s\n' '==== CyberPatriot Audit and Defense Utility ===='
    printf '\n%s\n' \
        'Look for security issues.               --(1)' \
        'Look for and repair security issues.    --(2)' \
        'View more information.                  --(3)' \
        'Quit the program.                       --(4)'
    printf '\n%s' 'Select an option to continue: '
    read -r menu__response
}
