# Boot logo

The first screen of a boot has no logo: only the disk password field, and
then the progress bar, in the middle of the screen. Colors still follow the
theme.

The login screen (asked after a logout, not at boot) keeps Omarchy's logo: it
runs from `/usr/share/omarchy`, which this project never edits. The shutdown
screen keeps its icon.

## How it works

That screen is not Plymouth: it is Omarchy's own splash, a Quickshell config
(`/usr/share/omarchy/default/splash/ui`) that the `omarchy-splash` mkinitcpio
hook builds into the boot image. `install.sh` adds a second hook,
`taomarchy-boot-logo`, that runs after it and changes two things in the image:

- `Logo.qml` is replaced with the empty one here;
- in `Splash.qml`, the field's line `y: logo.y + logo.height + 40` becomes
  `y: (parent.height - height) / 2`. The progress bar stands on the field, so
  it moves with it.

The image is built by root, so the hook reads root's copy in
`/etc/taomarchy-boot-logo`, not this folder.

Every later rebuild of the boot image (a kernel or Omarchy update) runs the
hook again by itself. If an update changes how the splash uses its logo, the
hook leaves Omarchy's logo in and prints a warning in the build output; if
only the field's line changed, the logo goes and the field stays below the
middle. Fix the checks in `initcpio-hook`, then run `./install.sh`.

If the splash ever fails to load at boot, it ends and the password is asked
on the text console.

To show a word or a picture instead of nothing, draw it in `Logo.qml` (a
810x190 box) and take the
centering out of `initcpio-hook`.

## Install

```
git clone https://github.com/praxis-dev/taomarchy-boot-logo ~/.local/share/taomarchy-boot-logo
cd ~/.local/share/taomarchy-boot-logo
./install.sh
```

Asks for the password and rebuilds the boot images. Run it again after
changing `Logo.qml` or `initcpio-hook`.

## Remove

```
./remove.sh
```

## Files outside this folder

- `/etc/taomarchy-boot-logo/Logo.qml`
- `/etc/initcpio/install/taomarchy-boot-logo`
- `/etc/mkinitcpio.conf.d/zz-taomarchy-boot-logo.conf`
