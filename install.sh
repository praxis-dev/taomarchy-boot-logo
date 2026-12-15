#!/bin/bash
# Takes the logo out of the boot image. Run again after changing Logo.qml or
# initcpio-hook. Asks for the password: in the terminal when there is one, in
# a dialog when there is not.
set -euo pipefail
here="$(dirname "$(readlink -f "$0")")"
cmd=("$here/root-install" "$here/Logo.qml")
if [[ -t 0 ]]; then
  sudo "${cmd[@]}"
else
  omarchy-shell -q omarchy.polkit expect "${cmd[*]}" "Remove the logo from the boot screen" 2>/dev/null || true
  pkexec "${cmd[@]}"
fi
