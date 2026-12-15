#!/bin/bash
# Takes the logo out of the boot image again: Omarchy's own comes back.
set -euo pipefail
here="$(dirname "$(readlink -f "$0")")"
cmd=("$here/root-install" --remove)
if [[ -t 0 ]]; then
  sudo "${cmd[@]}"
else
  omarchy-shell -q omarchy.polkit expect "${cmd[*]}" "Put Omarchy's logo back into the boot screen" 2>/dev/null || true
  pkexec "${cmd[@]}"
fi
