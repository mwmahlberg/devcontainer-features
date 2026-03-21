#!/usr/bin/env bash

set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
log_dir="${DOCKERD_LOG_DIR:-$script_dir/logs}"
timestamp="$(date +%Y%m%d-%H%M%S)"
log_file="$log_dir/dockerd-$timestamp.log"

mkdir -p "$log_dir"

echo "Writing dockerd log to $log_file" >&2

cmd=(
  dockerd
  --iptables=false
  --bridge=none
  --ip-forward=false
  --ip-masq=false
)

if (($# > 0)); then
  cmd+=("$@")
fi

"${cmd[@]}" 2>&1 | tee "$log_file" >&2
exit "${PIPESTATUS[0]}"
