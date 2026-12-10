# Installing TBA // OS on a Zorin laptop

For one machine at a time, with you at the keyboard. Written for **1.3.0~rc1** (Zorin OS 18.x, GNOME 46,
Wayland; first target the HP ProBook). The packages are attached to the GitHub release
[`v1.3.0-rc1`](https://github.com/WezzSide/tba-releases/releases/tag/v1.3.0-rc1); GitHub writes `~` in file
names as `.`, so `tba-zorin-assets_1.3.0~rc1_all.deb` downloads as `tba-zorin-assets_1.3.0.rc1_all.deb`.

What this release sets up by default:

- **Shell theme `TBA-Redline`** (top bar, menus, notifications). GTK, icons and cursor stay on `TBA-Void-Black`.
- **Wallpaper day cycle** (`tba wallpaper day`): four moods (night, dawn, day, dusk) rendered for the
  display at first login.
- The Pulse boot splash and Pulse GRUB theme, with console echo off at the passphrase prompt.

Two of the five packages change how the machine boots: `tba-zorin-boot` (classic splash, GRUB theme copy,
login background) and `tba-os-desktop` (Pulse splash, Pulse GRUB theme, initramfs script). Both rebuild the
initramfs of every installed kernel. If the disk is encrypted, the passphrase prompt is drawn by the splash,
so a broken splash can lock you out of a working system until you boot the recovery entry.

## Before

- [ ] A backup that restores: `tba-backup list` shows a snapshot from today, or another backup you trust.
- [ ] LUKS header copy off the machine (encrypted disks only), ideally on two USB sticks.
- [ ] A fallback kernel is installed: `ls /boot/vmlinuz-*` shows more than one.
- [ ] You know how to reach the GRUB menu (hold Shift or press Esc at power-on) and the recovery entry.
- [ ] `dconf dump / > ~/dconf-voor-tba.ini`
- [ ] Download the five `.deb` files and `SHA256SUMS` into one empty folder.
- [ ] `sha256sum -c SHA256SUMS` passes in that folder (rename the `.` back to `~` first, or check with
      `sed 's/~/./' SHA256SUMS | sha256sum -c`).

## Install

```sh
sudo apt install ./tba-*_all.deb
```

`tba-zorin-desktop` is the metapackage; it pins the other four at exactly the same version.

### New account or a machine without the user layer

The first login after install runs `tba-os-setup --first-login` once: it copies the user layer to
`~/tba-dotfiles`, loads the TBA dconf settings (Redline shell) and runs `tba wallpaper day`. Expect the
first login to take a few seconds longer while the day cycle renders.

### Machine that already has `~/tba-dotfiles` (the ProBook)

The package does not touch an existing `~/tba-dotfiles`. Bring the account in line by hand:

```sh
~/tba-dotfiles/install.sh --check      # read what it would change
~/tba-dotfiles/install.sh              # only if the list is what you expect; reloads dconf and runs tba wallpaper day
```

Or, to change only the two defaults of this release and nothing else:

```sh
gsettings set org.gnome.shell.extensions.user-theme name 'TBA-Redline'
tba wallpaper day
```

## First reboot (BOOT checklist)

- [ ] The GRUB menu is visible for 5 seconds and the countdown reads `AUTOBOOT IN n S`.
- [ ] The passphrase prompt is readable and accepts input.
- [ ] Escape shows the boot messages, and what you type after Escape is **not** shown. Enter returns to the prompt.
- [ ] The login screen appears and you can log in.
- [ ] Reboot once more into the recovery entry to confirm it still boots.
- [ ] Boot the fallback kernel once.
- [ ] `tba boot classic` and `tba boot pulse` both switch the splash (reboot after each).
- [ ] `tba doctor` shows no new critical line.

## First login checklist

- [ ] Top bar, menus and notifications are black with red accents (`TBA-Redline`).
- [ ] The wallpaper is the day cycle: `gsettings get org.gnome.desktop.background picture-uri` ends in
      `tba-void-day/void-black-day.xml`.
- [ ] Settings and Files show no Adwaita blue (selection, switches, focus ring).
- [ ] Apps in the menu show TBA icons; an app without one shows the Zorin icon, not the Adwaita one.
- [ ] The cursor is the TBA cursor, and `wait` is animated.
- [ ] `tba --version` prints `1.3.0~rc1`.

Note what fails, with a photo of the screen for boot problems, and add it to the release issue.

## If the splash is broken

1. At the GRUB menu, choose Advanced options, then the recovery entry (it boots without the splash).
2. `sudo update-alternatives --set default.plymouth /usr/share/plymouth/themes/bgrt/bgrt.plymouth`
3. `sudo update-initramfs -u -k all && sudo update-grub`, then reboot.

## Undo everything

```sh
dconf load / < ~/dconf-voor-tba.ini
sudo apt remove tba-zorin-desktop tba-os-desktop tba-zorin-boot tba-zorin-defaults tba-zorin-assets
```

Removing the packages rebuilds the initramfs and the GRUB menu; reboot and check the prompt again.
Removal leaves `~/tba-dotfiles` and its links in the account; delete them by hand if you want them gone.

## Upgrading later

apt skips a reinstall of the same version number. Use `sudo apt install --reinstall ./tba-*_all.deb` if
you rebuilt a package without changing its version. An upgrade does not refresh `~/tba-dotfiles` in an
existing account; run `tba-os-setup` by hand after removing or updating that copy.

## What has and has not been tested

- 1.3.0~beta9 (the same code as this release, minus the Redline default and two user-layer fixes):
  install, GRUB, passphrase prompt with Escape, recovery, fallback kernel, removal and reinstall in a Zorin
  18.1 VM with Secure Boot and LUKS; installable ISO booted and installed in a VM.
- Container install and removal in Ubuntu 24.04.
- **Not yet on real hardware.** No 1.3 build has been installed or booted on the ProBook or any other
  laptop, so the first laptop is the test. See the release notes for the list of hardware-blocked items.
