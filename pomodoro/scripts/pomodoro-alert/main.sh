#!/usr/bin/env bash

set -euo pipefail

name="${name:-Session}"

if test "${1:-}" = "prompt"; then
  printf '\a\n  %s is over.\n\n  r: start the next session\n  any other key: dismiss' "${name}"
  read -rsn1 key
  if test "${key}" = "r"; then
    uairctl resume
  fi
  exit 0
fi

clients="$(tmux list-clients -F '#{client_name}' 2>/dev/null)" || exit 0
self="$(realpath "$0")"

while read -r client; do
  tmux display-popup -c "${client}" -E -e "name=${name}" -w 44 -h 7 -T " pomodoro " "${self} prompt" &
done <<<"${clients}"
