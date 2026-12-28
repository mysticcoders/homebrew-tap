#!/bin/bash
# Points Formula/dragonscan.rb at the newest Dragonscan on PyPI. Changes nothing if it's already current.
# The download must match the fingerprint PyPI publishes, and the version only ever goes up.
set -euo pipefail
cd "$(dirname "$0")/.."
formula=Formula/dragonscan.rb

fail() { echo "update-dragonscan: $*" >&2; exit 1; }

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
curl -fsSL --retry 3 -o "$work/pypi.json" https://pypi.org/pypi/dragonscan/json
version=$(jq -r .info.version "$work/pypi.json")
url=$(jq -r '[.urls[] | select(.packagetype == "sdist" and (.yanked | not))][0].url' "$work/pypi.json")
sha=$(jq -r '[.urls[] | select(.packagetype == "sdist" and (.yanked | not))][0].digests.sha256' "$work/pypi.json")
current=$(sed -n 's/^  url ".*\/dragonscan-\(.*\)\.tar\.gz"$/\1/p' "$formula")

[[ $version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || fail "unexpected version from PyPI"
[[ $current =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || fail "couldn't find the current version in $formula"
[[ $url =~ ^https://files\.pythonhosted\.org/packages/[0-9a-f/]+/dragonscan-$version\.tar\.gz$ ]] || fail "unexpected download link from PyPI"
[[ $sha =~ ^[0-9a-f]{64}$ ]] || fail "unexpected fingerprint from PyPI"

if [[ $version == "$current" ]]; then echo "Already at $version"; exit 0; fi
[[ $(printf '%s\n' "$current" "$version" | sort -V | tail -1) == "$version" ]] || fail "PyPI has $version, which is older than $current"

curl -fsSL --retry 3 -o "$work/sdist" "$url"
[[ $(shasum -a 256 "$work/sdist" | cut -d' ' -f1) == "$sha" ]] || fail "the download doesn't match its fingerprint"

sed -e "s|^  url \".*\"$|  url \"$url\"|" -e "s|^  sha256 \".*\"$|  sha256 \"$sha\"|" "$formula" > "$work/formula"
cat "$work/formula" > "$formula"
if ! grep -qF "$url" "$formula" || ! grep -qF "$sha" "$formula"; then fail "the formula didn't take $version"; fi
echo "Updated $current to $version"
