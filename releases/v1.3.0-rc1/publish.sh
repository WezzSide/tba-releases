#!/usr/bin/env bash
# Publishes v1.3.0-rc1 as a GitHub pre-release with the five packages. Run on the ProBook after this PR is merged,
# from a checkout of tba-releases on main. The packages were built into ~/.local/share/tba-releases/v1.3.0-rc1.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
pkgs=${1:-$HOME/.local/share/tba-releases/v1.3.0-rc1}
cmp "$here/SHA256SUMS" "$pkgs/SHA256SUMS"
(cd "$pkgs" && sha256sum -c SHA256SUMS)
base=https://github.com/WezzSide/tba-releases/blob/main
sed -e "s#](source.patch)#]($base/releases/v1.3.0-rc1/source.patch)#" \
    -e "s#](SHA256SUMS)#]($base/releases/v1.3.0-rc1/SHA256SUMS)#" \
    -e "s#](../../docs/install-runbook.md)#]($base/docs/install-runbook.md)#" \
    -e "s#](../../CHANGELOG.md)#]($base/CHANGELOG.md)#" \
    "$here/RELEASE_NOTES.md" > "$pkgs/release-body.md"
gh release create v1.3.0-rc1 --repo WezzSide/tba-releases --target main --prerelease \
  --title "TBA // OS 1.3.0 rc 1 (pre-release)" --notes-file "$pkgs/release-body.md" \
  "$pkgs"/tba-*_1.3.0~rc1_all.deb "$pkgs/SHA256SUMS"
