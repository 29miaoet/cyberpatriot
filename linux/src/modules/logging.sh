#!/usr/bin/env bash

# Shared presentation and logging helpers. All symbols are module-prefixed.
logging__RED=$'\033[41m'
logging__GREEN=$'\033[42m'
logging__YELLOW=$'\033[43m'
logging__BLUE=$'\033[44m'
logging__RESET=$'\033[0m'
logging__DRYRUN=0
logging__PROGRESS_TOTAL=0
logging__PROGRESS_CURRENT=0
logging__PROGRESS_WIDTH=29
logging__REPORT_FILE="report.log"
logging__ERROR_FILE="errors.log"

logging__echo_color() {
    local color="$1"
    shift
    printf '%b%s%b\n' "$color" "$*" "$logging__RESET" >>"$logging__REPORT_FILE"
}

logging__draw_progress() {
    if ((logging__PROGRESS_TOTAL == 0)); then
        printf '\r[....................] 0/0' >&2
        return
    fi

    local filled=$((logging__PROGRESS_CURRENT * logging__PROGRESS_WIDTH / logging__PROGRESS_TOTAL))
    local empty=$((logging__PROGRESS_WIDTH - filled))
    local filled_bar empty_bar
    printf -v filled_bar '%*s' "$filled" ''
    printf -v empty_bar '%*s' "$empty" ''
    filled_bar=${filled_bar// /#}
    empty_bar=${empty_bar// /.}
    printf '\r[%s%s] %d/%d' "$filled_bar" "$empty_bar" \
        "$logging__PROGRESS_CURRENT" "$logging__PROGRESS_TOTAL" >&2
}

logging__progress_start() {
    [[ -n "${1:-}" ]] || {
        printf '%s\n' 'progress_start: missing total count' >&2
        return 1
    }
    logging__PROGRESS_TOTAL="$1"
    logging__PROGRESS_CURRENT=0
}

logging__progress_end() {
    printf '\n' >&2
}

logging__log_ok() {
    logging__draw_progress
    ((logging__PROGRESS_CURRENT += 1))
    logging__echo_color "$logging__GREEN" "[ OK ] $*"
}

logging__log_warn() {
    logging__draw_progress
    ((logging__PROGRESS_CURRENT += 1))
    logging__echo_color "$logging__YELLOW" "[WARN] $*"
}

logging__log_err() {
    logging__draw_progress
    ((logging__PROGRESS_CURRENT += 1))
    logging__echo_color "$logging__RED" "[RISK] $*"
}

logging__log_info() {
    logging__echo_color "$logging__BLUE" "[INFO] $*"
}

logging__confirm() {
    local reply
    read -r -p "$1 [y/N]: " reply
    [[ "$reply" =~ ^[Yy]$ ]]
}

logging__pause() {
    read -r -p 'Press ENTER to continue...'
}

# Avoid eval: callers pass an executable and its arguments separately.
logging__run() {
    if ((logging__DRYRUN)); then
        logging__log_warn "[DRY-RUN] $*"
    else
        "$@"
    fi
}
