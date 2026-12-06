#!/bin/sh
# Copy the public files to the folder the home-network service serves.
# Only these files are served: never the repo itself (.git, tests).
set -eu
cd "$(dirname "$0")"
WWW="${PT_START_CALC_WWW:-$HOME/.local/share/pt-start-calc/www}"
mkdir -p "$WWW"
for f in index.html apple-touch-icon.png manifest.webmanifest sw.js; do
  install -m 0644 "$f" "$WWW/$f.tmp" && mv -f "$WWW/$f.tmp" "$WWW/$f"
done
echo "deployed to $WWW"
