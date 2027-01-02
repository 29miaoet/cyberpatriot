#!/usr/bin/env bash

cleanup__available="false"
cleanup__CANDIDATE_PATHS=()

cleanup__check() {
  cleanup__CANDIDATE_PATHS=()
  [[ -d /usr/games ]] && cleanup__CANDIDATE_PATHS+=(/usr/games)

  local candidate
  for candidate in /home/*/Music/* /home/*/games/*; do
    [[ -e "$candidate" ]] && cleanup__CANDIDATE_PATHS+=("$candidate")
  done

  if (( ${#cleanup__CANDIDATE_PATHS[@]} > 0 )); then
    logging__log_warn "Cleanup candidates require review: ${#cleanup__CANDIDATE_PATHS[@]} path(s)."
    cleanup__available="true"
  else
    logging__log_ok 'No configured cleanup candidates were found.'
    cleanup__available="false"
  fi

  # TODO (major, retained): the legacy policy deletes broad system/user paths
  # without proving they are unauthorized. Keep review and confirmation in
  # place until a trusted allowlist is available.
}

cleanup__fix() {
  [[ "$cleanup__available" == 'true' ]] || return 0

  local candidate
  for candidate in "${cleanup__CANDIDATE_PATHS[@]}"; do
    if logging__confirm "Permanently remove ${candidate}?"; then
      sudo rm -rf -- "$candidate"
    fi
  done
  cleanup__available="false"
}
