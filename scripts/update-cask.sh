#!/usr/bin/env bash
# Updates Casks/nido.rb to a released version: ./scripts/update-cask.sh 1.0.1
# Downloads the .dmg from the GitHub Release, computes its sha256 and rewrites the cask.
set -euo pipefail

version="${1:?usage: update-cask.sh <version, e.g. 1.0.1>}"
version="${version#v}"
repo="Clempllg/Nido"
dmg="Nido_${version}_aarch64.dmg"
cask="$(cd "$(dirname "$0")/.." && pwd)/Casks/nido.rb"

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

curl -fsSL -o "$tmp/$dmg" "https://github.com/${repo}/releases/download/v${version}/${dmg}"
sha="$(shasum -a 256 "$tmp/$dmg" | cut -d' ' -f1)"

sed -i '' -E "s/^(  version )\"[^\"]*\"/\1\"${version}\"/" "$cask"
sed -i '' -E "s/^(  sha256 )\"[^\"]*\"/\1\"${sha}\"/" "$cask"

echo "Updated $cask to ${version} (sha256 ${sha})"
