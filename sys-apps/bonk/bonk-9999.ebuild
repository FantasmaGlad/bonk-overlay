# Copyright 2026 FantasmaGlad
# Distributed under the terms of the Bonk View-Only License

EAPI=8

RUST_MIN_VER="1.89.0"

inherit cargo git-r3 optfeature xdg

DESCRIPTION="Writes bootable images to USB drives and burns discs, with a window and a command line"
HOMEPAGE="https://bonk-os.app"
EGIT_REPO_URI="https://github.com/FantasmaGlad/Bonk.git"

LICENSE="MIT"
SLOT="0"
IUSE="+gui"
RESTRICT="test"

RDEPEND="
	!sys-apps/bonk-bin
	!sys-apps/bonk-cli-bin
"

src_unpack() {
	git-r3_src_unpack
	cd "${S}" || die
	cargo_live_src_unpack
}

src_configure() {
	local myfeatures=( $(usev gui) )
	cargo_src_configure --no-default-features
}

src_compile() {
	cargo_src_compile --package bonk
}

src_install() {
	dobin "$(cargo_target_dir)/bonk"
	if use gui; then
		insinto /usr/share/applications
		doins crates/bonk/assets/*.desktop
		local size
		for size in crates/bonk/assets/icons/*; do
			insinto "/usr/share/icons/hicolor/${size##*/}/apps"
			doins "${size}"/bonk.*
		done
	fi
}

pkg_postinst() {
	xdg_pkg_postinst
	optfeature "writing without root" "sys-fs/udisks sys-auth/polkit"
}
