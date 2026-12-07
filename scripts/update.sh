#!/bin/bash
# Usage: update.sh <version X.Y.Z> <directory holding the release .deb files>
set -euo pipefail
version=$1
dist=$2
for package in bonk-bin bonk-cli-bin; do
  folder=sys-apps/$package
  current=$(find "$folder" -name "$package-*.ebuild")
  [ "$current" = "$folder/$package-$version.ebuild" ] || git mv "$current" "$folder/$package-$version.ebuild"
  for file in "$dist/${package%-bin}_$version"-1_*.deb; do
    echo "DIST ${file##*/} $(stat -c %s "$file") BLAKE2B $(b2sum "$file" | cut -d' ' -f1) SHA512 $(sha512sum "$file" | cut -d' ' -f1)"
  done > "$folder/Manifest"
done
