#!/usr/bin/env bash

system_report__show() {
  local report_file="${logging__REPORT_FILE}"
  local error_file="${logging__ERROR_FILE}"

  if [[ -f "$report_file" ]]; then
    awk '!seen[$0]++' "$report_file" > "${report_file}.tmp" \
      && mv "${report_file}.tmp" "$report_file"
  fi
  if [[ -f "$error_file" ]]; then
    awk '!seen[$0]++' "$error_file" | sed '/^[[:space:]]*$/d' > "${error_file}.tmp" \
      && mv "${error_file}.tmp" "$error_file"
  fi

  printf '\n%s\n\n' 'System Reports:'
  [[ -f "$report_file" ]] && cat "$report_file"
  printf '\n%s\n\n' 'Errors encountered:'
  [[ -f "$error_file" ]] && cat "$error_file"
}
