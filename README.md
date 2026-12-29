# Boot logo

No Omarchy logo from power-on to the desktop, and none on the way down:

- the first screen of a boot shows only the disk password field, and then the
  progress bar, in the middle of the screen;
- the cover over the starting desktop shows the same bar in the same place,
  so the bar runs on without a jump;
- the login screen (asked after a logout) shows only the password field;
- the shutdown and restart screen is black, without the pixel icon;
- a locked screen that waits for its lock screen (for a moment after a wake,
  or when a monitor comes back) is black, without Hyprland's handwritten
  "Hyprland! :)".

Colors still follow the theme.

## How it works

Nothing under `/usr/share/omarchy` is edited. The first four screens draw
Omarchy's `Logo.qml` or its shutdown picture; each gets the empty one here in
its own way. The last is a picture of Hyprland's.

- **Boot splash.** It is not Plymouth but Omarchy's own splash, a Quickshell
  config (`/usr/share/omarchy/default/splash/ui`) that the `omarchy-splash`
  mkinitcpio hook builds into the boot image. A second hook,
  `taomarchy-boot-logo`, runs after it and replaces `Logo.qml` in the image.
  Every later rebuild of the image (a kernel or Omarchy update) runs it again.
- **Cover of the starting desktop.** Omarchy's `omarchy-launch-shell` starts it
  (`shell/startup-cover.qml`), and it loads the logo from `$OMARCHY_PATH`.
  `~/.local/bin/omarchy-launch-shell` runs Omarchy's launcher with
  `shim/quickshell` in front of `quickshell`; for the cover alone the shim sets
  an `OMARCHY_PATH` made of links to the real one, but for `Logo.qml`.
- **Login screen.** greetd starts `/usr/local/lib/taomarchy-boot-logo/greeter`
  in place of Omarchy's greeter. It runs Omarchy's greeter with the same shim,
  which runs the login screen from a copy of its folder with the logo replaced.
- **Shutdown screen.** The desktop and Plymouth after it both show
  `/var/lib/omarchy/login/shutdown.png`, which Omarchy draws anew at every
  theme change. A black picture is put there, and a systemd path unit puts it
  back each time.
- **Locked screen without a lock screen.** Hyprland draws
  `/usr/share/hypr/lockdead2.png` there, has no setting for it and looks in
  `/usr/share` first, so that file is replaced with the black picture
  (Hyprland's own is kept in `/usr/local/lib/taomarchy-boot-logo` for
  `remove.sh`), and a pacman hook replaces it again after every Hyprland
  update. `lockdead.png`, the page with the way out when the lock screen has
  really died, is left as it is.

The empty logo also does the centering: Omarchy stands the field and the bar
under the logo, so the logo moves itself up until they are in the middle.

`./check` prints one line per screen. A post-update hook runs it after every
Omarchy update and notifies when an update took a part out (Omarchy rewrote
the login configuration, or loads a logo in a new way); then the stock screen
shows, with its logo, until `./install.sh` is run or the checks are fixed. If
the boot splash ever fails to load, it ends and the password is asked on the
text console.

To show a word or a picture instead of nothing, draw it in `Logo.qml` (a
810x190 box) and take the offset out of it.

## Install

```
git clone https://github.com/praxis-dev/taomarchy-boot-logo ~/.local/share/taomarchy-boot-logo
cd ~/.local/share/taomarchy-boot-logo
./install.sh
```

Asks for the password and rebuilds the boot images. Run it again after
changing a file here. The boot splash and the shutdown screen change at once,
the cover at the next login, the login screen at the next boot.

## Remove

```
./remove.sh
```

## Files outside this folder

- `/etc/taomarchy-boot-logo/Logo.qml`
- `/etc/initcpio/install/taomarchy-boot-logo`
- `/etc/mkinitcpio.conf.d/zz-taomarchy-boot-logo.conf`
- `/usr/local/lib/taomarchy-boot-logo/`
- `/etc/systemd/system/taomarchy-boot-logo-shutdown.path` and `.service`
- the `command` line of the login screen in `/etc/greetd/config.toml`
- `/var/lib/omarchy/login/shutdown.png` (Omarchy's file, kept black)
- `/usr/share/hypr/lockdead2.png` (Hyprland's file, kept black)
- `/etc/pacman.d/hooks/taomarchy-boot-logo-lock.hook`
- `~/.local/bin/omarchy-launch-shell`
- `~/.config/omarchy/hooks/post-update.d/boot-logo`
