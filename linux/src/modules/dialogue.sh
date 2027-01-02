#!/usr/bin/env bash

dialogue__confirm__result="false"

dialogue__confirm() {
    local question="$1"
    local response
    local sane_response="false"
    printf '\n%s' question
    while [[ "$sane_response" == "false" ]]; do
        read -r response
        case "$response" in
        y | Y | yes | Yes | ok)
            dialogue__confirm__result="true"
            sane_response="true"
            ;;
        n | N | no | No)
            dialogue__confirm__result="false"
            sane_response="true"
            ;;
        *)
            printf '\n%s' 'Please enter a sane response.'
            ;;
        esac
    done
}
