# Changelog

All five packages (`tba-zorin-assets`, `tba-zorin-boot`, `tba-zorin-defaults`, `tba-os-desktop` and the
metapackage `tba-zorin-desktop`) share one version. Package files are attached to the GitHub releases of
this repository; GitHub writes `~` in file names as `.`. The source lives in the private `tba-dotfiles` repo.

## 1.3.0~rc1 (2026-12-10) — first 1.3 release candidate

Target: Zorin OS 18.x (built on 18.2), GNOME 46, Wayland, HP ProBook. Built from `tba-dotfiles` commit
`99bfdfa` plus the change in [`releases/v1.3.0-rc1/source.patch`](releases/v1.3.0-rc1/source.patch).
Not yet installed on real hardware; see the [release notes](releases/v1.3.0-rc1/RELEASE_NOTES.md).

- Default shell theme is now **TBA-Redline** (was `TBA-Void-Black-Shell`). GTK, icons and cursor stay on Void Black.
- The wallpaper day cycle (`tba wallpaper day`) stays the default and runs at first login.
- The `tba theme` maintenance commands no longer replace the icon theme while TBA BLACK VAULT is active.
- `install.sh` restores the managed terminal typography (JetBrainsMono Nerd Font Mono).
- The defaults package is built against Zorin OS 18.2 (previous builds: 18.1).
- Everything in 1.3.0~beta1 to beta9 below.

## 1.3.0~beta9 (2026-12-03)

- Security: Escape at the Pulse passphrase prompt no longer shows what is typed (initramfs script turns
  console echo off before Plymouth, back on for the rescue shell). The initramfs of every kernel is rebuilt.
- GRUB Pulse theme: countdown reads `AUTOBOOT IN n S`; key legend uses plain letters.
- `tba boot status` caches its answer until the initramfs changes.
- Day-cycle wallpapers render about twenty times faster (163 s to 8 s for the 4K set).
- GTK 4: the icon grid in Files selects on the profile colour.
- Installable ISO built without Cubic (`packaging/build-iso.sh`), tested in a VM.
- Removal of all five packages tested in the VM.
- Published as pre-release `v1.3.0-beta9` on 2026-12-10; superseded by 1.3.0~rc1.

## 1.3.0~beta8 (2026-12-02)

- GTK 4 themes: all three pages of `gtk4-widget-factory` render on the profile colours.

## 1.3.0~beta7 (2026-12-02)

- `tba theme` switches GTK, icons, cursor, shell theme and wallpaper to one profile, with `--dry-run`.
- Opt-in login-screen cursor and icon theme in the defaults builder (`TBA_GREETER=1`, off in releases).
- Install runbook and a CI workflow (not yet run on GitHub).

## 1.3.0~beta6 (2026-12-02)

- GTK 3 and GTK 4 themes: Adwaita blue removed from checkboxes, radios, tabs, calendar, links and entries.

## 1.3.0~beta5 (2026-12-02)

- `tba wallpaper day` picks the 4K, 16:10, ultrawide or portrait variant for the display.

## 1.3.0~beta4 (2026-12-02)

- Symbolic icons redrawn as outlines; 44 new status icons; 41 file-type icons; alias icons as symlinks.

## 1.3.0~beta3 (2026-12-02)

- Application icon coverage: 174 of 185 visible launchers on the ProBook (was 38).

## 1.3.0~beta2 (2026-12-02)

- Six new cursor shapes and an animated `wait` cursor; `tools/contact-sheet`; logotype candidate (unused).

## 1.3.0~beta1 (2026-12-02)

- Void Black on the TBA OS 2.0 tokens (canvas `#050608`, accent `#FF1744`); dithered wallpapers without banding.
- Icon themes inherit `ZorinGrey-Dark` first; 18 sound cues instead of 6; 64 px cursors.
- `tba doctor` checks user-layer links and backups; `tba --version`.

## 1.2.1

- First build from the recovered source; `tba-zorin-defaults` as a package (Zorin 18.1); `tba-zorin-desktop` metapackage.

## 1.2.0

- `tba-os-desktop` 1.2.0 and the `dpkg-repack` builds of `tba-zorin-assets` / `tba-zorin-boot` 1.1.0.
