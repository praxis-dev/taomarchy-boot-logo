#!/bin/bash
# Puts Omarchy's logo back everywhere. Asks for the password like install.sh.
set -euo pipefail
here="$(dirname "$(readlink -f "$0")")"
[[ ~/.local/bin/omarchy-launch-shell -ef $here/bin/omarchy-launch-shell ]] && rm -f ~/.local/bin/omarchy-launch-shell
rm -f ~/.config/omarchy/hooks/post-update.d/boot-logo
cmd=("$here/root-install" --remove)
if [[ -t 0 ]]; then
  sudo "${cmd[@]}"
else
  omarchy-shell -q omarchy.polkit expect "${cmd[*]}" "Put the logo back on the boot, login and shutdown screens" 2>/dev/null || true
  pkexec "${cmd[@]}"
fi
# Omarchy's shutdown picture, in the theme's color.
omarchy-theme-set-splash 2>/dev/null || true
