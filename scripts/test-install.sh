#!/bin/sh
set -eu
overlay=${1:?usage: test-install.sh <overlay directory> <directory of the release .deb files>}
dist=${2:?usage: test-install.sh <overlay directory> <directory of the release .deb files>}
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
# With the verified files in distfiles, Portage downloads none.
cp "$dist"/*.deb /var/cache/distfiles/
getuto
emerge --pretend --quiet --getbinpkg =sys-apps/bonk-9999
emerge --quiet --getbinpkg sys-apps/bonk-bin
check_version
emerge --quiet --unmerge sys-apps/bonk-bin
emerge --quiet --getbinpkg sys-apps/bonk-cli-bin
check_version
emerge --quiet --unmerge sys-apps/bonk-cli-bin
emerge --quiet --getbinpkg sys-apps/bonk-bin
check_version
