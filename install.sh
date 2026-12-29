#!/bin/bash
# Takes Omarchy's logo out of the boot splash, the cover of the starting
# desktop, the login screen and the shutdown screen. Run again after changing
# a file here. Asks for the password: in the terminal when there is one, in a
# dialog when there is not.
set -euo pipefail
here="$(dirname "$(readlink -f "$0")")"

# The cover of the starting desktop: Omarchy's launcher of the shell, started
# through ours (from the next login).
mkdir -p ~/.local/bin ~/.config/omarchy/hooks/post-update.d
ln -sfn "$here/bin/omarchy-launch-shell" ~/.local/bin/omarchy-launch-shell
printf '%s\n' '#!/bin/bash' "exec \"$here/check\" --notify" >~/.config/omarchy/hooks/post-update.d/boot-logo
chmod +x ~/.config/omarchy/hooks/post-update.d/boot-logo

cmd=("$here/root-install")
if [[ -t 0 ]]; then
  sudo "${cmd[@]}"
else
  omarchy-shell -q omarchy.polkit expect "${cmd[*]}" "Remove the logo from the boot, login and shutdown screens" 2>/dev/null || true
  pkexec "${cmd[@]}"
fi
"$here/check"
