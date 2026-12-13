#!/usr/bin/env bash

set -euo pipefail

POLL_SECONDS=60

has_live_ssh_session() {
  local id service state

  for id in $(loginctl list-sessions --no-legend | awk '{print $1}'); do
    service="$(loginctl show-session "${id}" --property=Service --value)"
    state="$(loginctl show-session "${id}" --property=State --value)"

    # Disconnected sessions linger as "closing" while their processes live on.
    if test "${service}" = "sshd" && test "${state}" != "closing"; then
      return 0
    fi
  done

  return 1
}

while has_live_ssh_session; do
  sleep "${POLL_SECONDS}"
done

systemctl suspend
