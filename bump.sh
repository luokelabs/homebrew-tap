#!/bin/bash
# Point Formula/luoke-engine.rb at the latest release of luokelabs/luoke-engine.
#   ./bump.sh            rewrites the formula if the release or its checksum changed; prints what it did
# Needs gh (GH_TOKEN, or a logged-in gh) and curl. The checksum is the one published beside the archive.
set -euo pipefail
cd "$(dirname "$0")"
repo=luokelabs/luoke-engine
formula=Formula/luoke-engine.rb

tag="$(gh api "repos/$repo/releases/latest" -q .tag_name)"
[[ "$tag" =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "unexpected tag: $tag" >&2; exit 1; }
ver="${tag#v}"
file="luoke-engine-$ver-macos-arm64.tar.gz"
url="https://github.com/$repo/releases/download/$tag/$file"
sha="$(curl -fsSL --retry 3 "$url.sha256" | awk '{print $1; exit}')"
[[ "$sha" =~ ^[0-9a-f]{64}$ ]] || { echo "unexpected checksum for $file: $sha" >&2; exit 1; }

sed -i.bak -E \
  -e "s|^  url \".*\"$|  url \"$url\"|" \
  -e "s|^  version \".*\"$|  version \"$ver\"|" \
  -e "s|^  sha256 \".*\"$|  sha256 \"$sha\"|" "$formula"
rm -f "$formula.bak"
grep -q "^  url \"$url\"$" "$formula" && grep -q "^  sha256 \"$sha\"$" "$formula" && grep -q "^  version \"$ver\"$" "$formula" \
  || { echo "the formula did not take the new values" >&2; exit 1; }
if git diff --quiet -- "$formula"; then echo "already at $ver ($sha)"; else echo "updated to $ver ($sha)"; fi
