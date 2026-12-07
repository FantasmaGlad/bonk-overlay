# Copyright 2026 FantasmaGlad
# Distributed under the terms of the MIT License

EAPI=8

inherit optfeature unpacker xdg

DESCRIPTION="Write bootable images to USB drives, with a window and a command line"
HOMEPAGE="https://bonk-os.app"
RELEASE="https://github.com/FantasmaGlad/Bonk/releases/download/v${PV}"
SRC_URI="
	amd64? ( ${RELEASE}/bonk_${PV}-1_amd64.deb )
	arm64? ( ${RELEASE}/bonk_${PV}-1_arm64.deb )
	riscv? ( ${RELEASE}/bonk_${PV}-1_riscv64.deb )
	x86? ( ${RELEASE}/bonk_${PV}-1_i386.deb )
"
S="${WORKDIR}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="-* ~amd64 ~arm64 ~riscv ~x86"
IUSE="cpu_flags_x86_sse2"
REQUIRED_USE="x86? ( cpu_flags_x86_sse2 )"
RESTRICT="strip"

RDEPEND="
	sys-libs/glibc
	!sys-apps/bonk
	!sys-apps/bonk-cli-bin
"

QA_PREBUILT="usr/bin/bonk"

src_install() {
	dobin usr/bin/bonk
	insinto /usr/share
	doins -r usr/share/applications usr/share/icons
	gunzip usr/share/man/man1/*.gz || die
	doman usr/share/man/man1/*.1
}

pkg_postinst() {
	xdg_pkg_postinst
	optfeature "writing without root" "sys-fs/udisks sys-auth/polkit"
}
