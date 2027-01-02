# Copyright 2026 FantasmaGlad
# Distributed under the terms of the MIT License

EAPI=8

inherit optfeature shell-completion unpacker

DESCRIPTION="Writes bootable images to USB drives and burns discs, command line only"
HOMEPAGE="https://bonk-os.app"
RELEASE="https://packages.bonk-os.app/dl/gentoo/v${PV}"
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
	dodoc usr/share/doc/bonk-cli/THIRD-PARTY-NOTICES.txt
	gunzip usr/share/man/man1/*.gz || die
	doman usr/share/man/man1/*.1
	dobashcomp usr/share/bash-completion/completions/bonk
	dozshcomp usr/share/zsh/vendor-completions/_bonk
	dofishcomp usr/share/fish/vendor_completions.d/bonk.fish
}

pkg_postinst() {
	optfeature "writing without root" "sys-fs/udisks sys-auth/polkit"
}
