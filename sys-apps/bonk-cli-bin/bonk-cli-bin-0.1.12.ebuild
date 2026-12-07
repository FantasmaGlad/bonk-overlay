# Copyright 2026 FantasmaGlad
# Distributed under the terms of the MIT License

EAPI=8

inherit optfeature unpacker

DESCRIPTION="Write bootable images to USB drives, command line only"
HOMEPAGE="https://bonk-os.app"
RELEASE="https://github.com/FantasmaGlad/Bonk/releases/download/v${PV}"
SRC_URI="
	amd64? ( ${RELEASE}/bonk-cli_${PV}-1_amd64.deb )
	arm64? ( ${RELEASE}/bonk-cli_${PV}-1_arm64.deb )
	riscv? ( ${RELEASE}/bonk-cli_${PV}-1_riscv64.deb )
	x86? ( ${RELEASE}/bonk-cli_${PV}-1_i386.deb )
"
S="${WORKDIR}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="-* ~amd64 ~arm64 ~riscv ~x86"
IUSE="cpu_flags_x86_sse2"
REQUIRED_USE="x86? ( cpu_flags_x86_sse2 )"
RESTRICT="strip"

RDEPEND="
	!sys-apps/bonk
	!sys-apps/bonk-bin
"

QA_PREBUILT="usr/bin/bonk"

src_install() {
	dobin usr/bin/bonk
	gunzip usr/share/man/man1/*.gz || die
	doman usr/share/man/man1/*.1
}

pkg_postinst() {
	optfeature "writing without root" "sys-fs/udisks sys-auth/polkit"
}
