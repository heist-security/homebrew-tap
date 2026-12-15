#!/usr/bin/env bash
# Updates Formula/heist.rb to the newest published heist CLI release
# (cmd/heist/vX.Y.Z in heist-go): its url and the source tarball's sha256.
#
# Only published CLI releases count: SDK releases (vX.Y.Z) and drafts are
# skipped. heist-go's release workflow creates a release's tag before
# publishing it, so a tag alone doesn't mean the release is done.
#
# Prints the new version (for example 0.11.0) on stdout if it changed the
# formula, and nothing if the formula is already on the newest release. Needs
# gh, authenticated through GH_TOKEN.
#
# Usage: scripts/bump-formula.sh
set -euo pipefail

formula=Formula/heist.rb
archive=https://github.com/heist-security/heist-go/archive/refs/tags/cmd/heist/v

current="$(sed -n "s|^  url \"${archive}\(.*\)\.tar\.gz\"$|\1|p" "$formula")"
if [ -z "$current" ]; then
  echo "no url starting with $archive in $formula" >&2
  exit 1
fi

latest="$(gh api --paginate repos/heist-security/heist-go/releases \
  --jq '.[] | select(.draft == false and .prerelease == false) | .tag_name' |
  grep -E '^cmd/heist/v(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)$' |
  sed 's|^cmd/heist/v||' | sort -V | tail -n 1 || true)"

if [ -z "$latest" ]; then
  echo "no published heist CLI release found" >&2
  exit 1
fi
if [ "$(printf '%s\n%s\n' "$current" "$latest" | sort -V | tail -n 1)" = "$current" ]; then
  echo "$formula is on $current, the newest release" >&2
  exit 0
fi

echo "updating $formula from $current to $latest" >&2
url="${archive}${latest}.tar.gz"
sha256="$(curl -fsSL "$url" | shasum -a 256 | cut -d ' ' -f 1)"

# A temporary file rather than sed -i, which differs between macOS and Linux.
tmp="$(mktemp)"
sed -e "s|^  url \".*\"$|  url \"${url}\"|" \
  -e "s|^  sha256 \".*\"$|  sha256 \"${sha256}\"|" "$formula" > "$tmp"
cat "$tmp" > "$formula"
rm "$tmp"

if ! grep -qF "  url \"${url}\"" "$formula" || ! grep -qF "  sha256 \"${sha256}\"" "$formula"; then
  echo "failed to update the url and sha256 in $formula" >&2
  exit 1
fi
echo "$latest"
