# Copyright 2026 FantasmaGlad
# Distributed under the terms of the MIT License

EAPI=8

inherit optfeature shell-completion unpacker xdg

DESCRIPTION="Writes bootable images to USB drives and burns discs, window and command line"
HOMEPAGE="https://bonk-os.app"
RELEASE="https://packages.bonk-os.app/dl/gentoo/v${PV}"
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
	dodoc usr/share/doc/bonk/THIRD-PARTY-NOTICES.txt
	insinto /usr/share
	doins -r usr/share/applications usr/share/icons usr/share/metainfo
	gunzip usr/share/man/man1/*.gz || die
	doman usr/share/man/man1/*.1
	dobashcomp usr/share/bash-completion/completions/bonk
	dozshcomp usr/share/zsh/vendor-completions/_bonk
	dofishcomp usr/share/fish/vendor_completions.d/bonk.fish
}

pkg_postinst() {
	xdg_pkg_postinst
	optfeature "writing without root" "sys-fs/udisks sys-auth/polkit"
}
