#!/bin/sh
# Usage, in a Gentoo container holding the Portage tree: test-install.sh <overlay directory> <directory holding the release .deb files>
set -eu
overlay=$1
dist=$2
arch=$(portageq envvar ARCH)
check_version() {
  expected="bonk $(find "$overlay/sys-apps/bonk-bin" -name '*.ebuild' | sed 's/.*bonk-bin-\(.*\)\.ebuild/\1/')"
  actual=$(bonk --version)
  [ "$actual" = "$expected" ] || { echo "ERROR: \"$actual\" instead of \"$expected\""; exit 1; }
  echo "OK $actual"
}
mkdir -p /etc/portage/repos.conf /etc/portage/package.accept_keywords /var/db/repos/bonk
cp -r "$overlay/." /var/db/repos/bonk/
printf '[bonk]\nlocation = /var/db/repos/bonk\n' > /etc/portage/repos.conf/bonk.conf
printf 'sys-apps/bonk-bin ~%s\nsys-apps/bonk-cli-bin ~%s\nsys-apps/bonk **\n' "$arch" "$arch" > /etc/portage/package.accept_keywords/bonk
# The files come from the directory, checked against the Manifest: no download decides what is installed.
cp "$dist"/*.deb /var/cache/distfiles/
# Dependencies come from Gentoo's binary packages: compiling them takes the whole job.
getuto
# The live ebuild is only resolved: building it takes longer than the job.
emerge --pretend --quiet --getbinpkg =sys-apps/bonk-9999
emerge --quiet --getbinpkg sys-apps/bonk-bin
check_version
emerge --quiet --unmerge sys-apps/bonk-bin
emerge --quiet --getbinpkg sys-apps/bonk-cli-bin
check_version
emerge --quiet --unmerge sys-apps/bonk-cli-bin
emerge --quiet --getbinpkg sys-apps/bonk-bin
check_version
