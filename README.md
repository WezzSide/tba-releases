# tba-releases

Release store for **TBA // OS**, THE BLACK AGENCY desktop collection for Zorin OS. The package files
(`.deb`) are attached to the [GitHub releases](https://github.com/WezzSide/tba-releases/releases); this
repository holds what goes with them: release notes, checksums, the changelog and the install runbook.
The source is in the private `tba-dotfiles` repository and is not published here.

## Current release

**1.3.0~rc1** — first release candidate of build 1.3 (Zorin OS 18.x, GNOME 46, Wayland, HP ProBook).
Defaults: `TBA-Redline` shell theme and the wallpaper day cycle.

- [Release notes](releases/v1.3.0-rc1/RELEASE_NOTES.md), including what still needs a hardware test
- [Install runbook](docs/install-runbook.md)
- [Changelog](CHANGELOG.md)

## Packages

| Package | What it installs |
|---|---|
| `tba-zorin-desktop` | Metapackage: the four below at exactly one version |
| `tba-zorin-assets` | GTK 3/4 and shell themes for four profiles (Void Black, Redline, Signal, Blackout), icons, cursors, sounds, wallpapers |
| `tba-zorin-boot` | Classic boot splash, GRUB theme copy, login screen background |
| `tba-zorin-defaults` | User-overridable GNOME defaults for the Zorin sessions |
| `tba-os-desktop` | User layer (`tba` command, shell, terminal, dconf), Pulse boot splash and GRUB theme, first-login setup |

Install with `sudo apt install ./tba-*_all.deb` after `sha256sum -c SHA256SUMS`; read the runbook first,
because two packages change the boot chain.

## Layout

```text
CHANGELOG.md                     all versions
docs/install-runbook.md          per-machine install, reboot checklist, undo
releases/<tag>/RELEASE_NOTES.md  body of the GitHub release
releases/<tag>/SHA256SUMS        checksums of the attached packages
releases/<tag>/source.patch      source changes on top of the named tba-dotfiles commit, if any
releases/<tag>/publish.sh        creates the GitHub release with the packages (run after merge)
```

Nothing in this repository may contain secrets, machine notes or files that are not TBA's own.
