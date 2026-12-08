#!/bin/bash
set -euo pipefail
version=${1:?usage: update.sh <version X.Y.Z> <directory of the release .deb and .ebuild files>}
dist=${2:?usage: update.sh <version X.Y.Z> <directory of the release .deb and .ebuild files>}
for package in bonk-bin bonk-cli-bin; do
  folder=sys-apps/$package
  find "$folder" -name "$package-*.ebuild" -delete
  cp "$dist/$package-$version.ebuild" "$folder/"
  for file in "$dist/${package%-bin}_$version"-1_*.deb; do
    echo "DIST ${file##*/} $(stat -c %s "$file") BLAKE2B $(b2sum "$file" | cut -d' ' -f1) SHA512 $(sha512sum "$file" | cut -d' ' -f1)"
  done > "$folder/Manifest"
done
