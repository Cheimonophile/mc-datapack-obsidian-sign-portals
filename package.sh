#!/bin/sh
# Package the data pack (pack.mcmeta + data/) from the current commit into dist/.
# Only committed files are included; uncommitted changes are left out.
set -eu

cd "$(dirname "$0")"

branch=$(git rev-parse --abbrev-ref HEAD | tr / -)
out="dist/obsidian-sign-portals-$branch.zip"

if [ -n "$(git status --porcelain -- pack.mcmeta data)" ]; then
  echo "warning: uncommitted changes in pack.mcmeta or data/ are not included" >&2
fi

mkdir -p dist
git archive --format=zip -o "$out" HEAD pack.mcmeta data
echo "$out"
