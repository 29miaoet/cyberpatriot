#!/usr/bin/env bash

unauthorized_media__available="false"
unauthorized_media__mp3_files=()
unauthorized_media__ogg_files=()

unauthorized_media__check() {
  unauthorized_media__mp3_files=()
  unauthorized_media__ogg_files=()

  if ! command -v locate >/dev/null 2>&1; then
    logging__log_warn 'locate is unavailable; skipping media-file discovery.'
    unauthorized_media__available="false"
    return 0
  fi

  mapfile -t unauthorized_media__mp3_files < <(sudo locate '*.mp3' 2>>"${logging__ERROR_FILE}")
  mapfile -t unauthorized_media__ogg_files < <(sudo locate '*.ogg' 2>>"${logging__ERROR_FILE}")

  if (( ${#unauthorized_media__mp3_files[@]} > 0 || ${#unauthorized_media__ogg_files[@]} > 0 )); then
    logging__log_warn 'Potentially unauthorized MP3/OGG files were found; review before removal.'
    unauthorized_media__available="true"
  else
    logging__log_ok 'No MP3 or OGG files were found by locate.'
    unauthorized_media__available="false"
  fi

  # TODO (major, retained): locate reads an index that may be stale and its
  # file set is not an authorization policy. Review candidates before deletion.
}

unauthorized_media__fix() {
  [[ "$unauthorized_media__available" == 'true' ]] || return 0

  local media_file
  for media_file in "${unauthorized_media__mp3_files[@]}" "${unauthorized_media__ogg_files[@]}"; do
    [[ -n "$media_file" ]] || continue
    if logging__confirm "Delete candidate media file ${media_file}?"; then
      sudo rm -v -- "$media_file"
    fi
  done
  unauthorized_media__available="false"
}
