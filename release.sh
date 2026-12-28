#!/bin/bash
# Publish the extension: bump "version" in manifest.json, then run ./release.sh
# It rebuilds the zip that the README links to, commits it and pushes.
set -euo pipefail
cd "$(dirname "$0")"
V=$(node -p "require('./manifest.json').version")
rm -rf build && mkdir -p build/condense/icons download
cp manifest.json background.js content.js core.js build/condense/ && cp icons/*.png build/condense/icons/
rm -f download/condense-extension.zip
(cd build && zip -qrX ../download/condense-extension.zip condense)
[ "${1:-}" = "--build-only" ] && exit 0
git add manifest.json download/condense-extension.zip
git commit -m "Release v$V"
git push
