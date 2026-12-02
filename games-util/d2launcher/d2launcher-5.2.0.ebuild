EAPI=8

inherit xdg

DESCRIPTION="Launcher for Diablo 2, Median XL and D2 Stats"
HOMEPAGE="https://github.com/murkl/d2launcher"
SRC_URI="https://github.com/murkl/d2launcher/releases/download/${PV}/${PN}-${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	app-emulation/wine-staging
	gnome-extra/zenity
	net-misc/curl
	app-arch/7zip
	app-arch/unrar
	app-misc/jq
	x11-misc/wmctrl
	=sys-fs/fuse-2.9.9-r2
	app-arch/zip
	>=dev-util/xdelta-3.0.11-r1
"

RDEPEND="${DEPEND}"

src_install() {
	dodir /opt/d2launcher/
	insinto /opt/d2launcher
	doins -r ${S}/tweaks || die "Install failed!"
	doins ${S}/d2launcher || die "Install failed!"
	doins ${S}/d2launcher.svg || die "Install failed!"
	fperms +x "/opt/${PN}/${PN}"

	dodir /usr/share/applications
	insinto /usr/share/applications
	doins "${FILESDIR}/${PN}.desktop" || die "Install failed!"
}

pkg_postinst() {
	xdg_pkg_postinst
}

pkg_postrm() {
	xdg_pkg_postrm
}
