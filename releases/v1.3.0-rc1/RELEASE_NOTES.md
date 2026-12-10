# TBA // OS 1.3.0 release candidate 1

First release candidate of build 1.3 of the TBA // OS desktop collection for Zorin OS.
Published as a **pre-release** until the hardware checks below pass on the ProBook.

| | |
|---|---|
| Version | `1.3.0~rc1` (tag `v1.3.0-rc1`) |
| Target | Zorin OS 18.x (built on 18.2), GNOME 46, Wayland, HP ProBook |
| Source | `tba-dotfiles` commit `99bfdfa` + [`source.patch`](source.patch) |
| Defaults | Shell theme `TBA-Redline`; wallpaper day cycle (`tba wallpaper day`); GTK, icons and cursor `TBA-Void-Black` |
| Checksums | [`SHA256SUMS`](SHA256SUMS) |
| Install | [`docs/install-runbook.md`](../../docs/install-runbook.md) |

## Install

Download the five `.deb` files and `SHA256SUMS` into an empty folder, then:

```sh
sed 's/~/./' SHA256SUMS | sha256sum -c     # GitHub writes ~ as . in file names
sudo apt install ./tba-*_all.deb
```

Read the runbook first: `tba-zorin-boot` and `tba-os-desktop` change the boot chain and rebuild the
initramfs of every kernel. Have a backup, the LUKS header off the machine and a fallback kernel.

## What is new since 1.2

- **Security:** Escape at the Pulse passphrase prompt no longer shows what you type.
- **Default look:** Redline shell theme; the four-mood wallpaper day cycle, rendered at first login in
  about 8 seconds and fitted to 4K, 16:10, ultrawide or portrait displays.
- **Themes:** no Adwaita blue in GTK 3 and GTK 4 widget galleries, Files selection on the profile colour;
  Void Black on the TBA OS 2.0 tokens with banding-free wallpapers.
- **Icons:** 174 of 185 launchers on the ProBook have a TBA icon (was 38); 62 symbolic status icons; 41
  file-type icons; Zorin icons as fallback before Adwaita.
- **Cursors and sounds:** 64 px cursors, six new shapes, animated `wait`; 18 sound cues.
- **GRUB:** countdown reads `AUTOBOOT IN n S`; all labels render.
- **Tools:** `tba theme` (one profile on every surface, respects TBA BLACK VAULT), `tba doctor`,
  `tba boot status`, `tba --version`.
- Full list: [CHANGELOG.md](../../CHANGELOG.md).

## Tested

- 1.3.0~beta9 (same code minus the two defaults and two user-layer fixes) in a Zorin 18.1 VM with Secure
  Boot and LUKS: install over beta 8, GRUB, passphrase prompt with Escape, rescue shell, recovery entry,
  fallback kernel, removal of all five packages, reinstall.
- Installable ISO (`packaging/build-iso.sh`) booted and installed in a VM with Secure Boot and encryption.
- Container install and removal in Ubuntu 24.04 for every beta.
- 1.3.0~rc1 itself: built on the ProBook (Zorin 18.2); defaults verified by an isolated schema compile;
  `packaging/test-install.sh` installs and removes all five in an Ubuntu 24.04 container (exit 0; GRUB theme
  not applied in a container, as with beta 9).

## Known issues

- Removing the packages leaves `~/tba-dotfiles`, its links and the dconf settings in the account
  (runbook has the dconf undo).
- An upgrade does not refresh `~/tba-dotfiles` in an existing account; re-run `tba-os-setup` by hand.
- apt skips a reinstall of the same version; use `--reinstall`.
- The fallback kernel now also gets the Pulse splash; recovery entries boot without a splash.
- Login screen: the background mark sits behind the user list and the Zorin logo still shows (beta 8 finding 3).
- `picture-uri-dark` names `Zorin-Dark.jpg` until the day cycle has run at first login (beta 8 finding 8).
- The blue-grey neutrals in the GTK 3 and shell stylesheets wait for your visual review (decision D-0).

## Blocked on hardware testing

These build 1.3 tasklist items cannot be closed in a VM or a container. They need the release installed
and booted on the ProBook (or another laptop), and they decide whether rc1 becomes 1.3.0.

| ID | What has to be seen on the machine |
|---|---|
| I1 | Install rc1 on the ProBook; first login; upgrade path from the installed 1.1.0-1 / 1.2.0 packages |
| N7 | Boot package installed and the BOOT checklist passing after one reboot |
| BOOT | GRUB menu 5 s, passphrase prompt readable, Escape hides typing, recovery entry, `tba boot classic` / `pulse` |
| R8 | `/usr/share/tba-os/dotfiles` matches the repo (done by installing rc1) |
| B4 | Settings and Files on the live desktop without Adwaita blue |
| B5 | Full shell stylesheet works without the user-level `TBA-Void-Black-Shell` |
| N3, N4, C1–C4 | Zorin icon fallback, launcher icon, app/status/file-type icons and cursors seen on screen |
| C5 | Somebody listens to the 18 sound cues |
| E1, E4 | Wallpapers at 100 % on a 4K panel; day cycle on 16:10, ultrawide and portrait displays |
| D1, D2, D4, D5 | Lettering candidates for Plymouth, GRUB and GDM booted and rendered (also need your acceptance of the lettering, A1–A6) |
| N8 | Greeter cursor and icons on the real login screen (opt-in build) |
| I4 | ISO started from Ventoy and installed on real hardware |
| F1, F2 | Second laptop: eligibility recorded, upgrade 1.2 to 1.3 with one command |
| H5 | dracut and TPM2 keyslot on the ProBook (after N7), then a fresh LUKS header copy |
| H1 | Second USB copy of the LUKS header, checksums compared |
