# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop pax-utils unpacker

MY_PV="${PV/_p/f}"

DESCRIPTION="Unity game engine editor (prebuilt binary)"
HOMEPAGE="https://unity.com"
SRC_URI="Unity-${MY_PV}.tar.xz"

LICENSE="all-rights-reserved"
SLOT="${MY_PV}"
KEYWORDS="-* ~amd64"
RESTRICT="fetch mirror bindist strip"

RDEPEND="dev-libs/glib:2
	dev-libs/icu:=
	dev-libs/nspr
	dev-libs/nss
	media-libs/alsa-lib
	media-libs/mesa
	media-libs/fontconfig
	media-libs/freetype:2
	net-print/cups
	sys-apps/dbus
	sys-libs/zlib
	x11-libs/cairo
	x11-libs/gdk-pixbuf:2
	x11-libs/gtk+:3
	x11-libs/libX11
	x11-libs/libXcomposite
	x11-libs/libXcursor
	x11-libs/libXdamage
	x11-libs/libXext
	x11-libs/libXfixes
	x11-libs/libXi
	x11-libs/libXrandr
	x11-libs/libXrender
	x11-libs/libXScrnSaver
	x11-libs/libXtst
	x11-libs/pango"

S="${WORKDIR}"

DESTDIR="/opt/unity-editor-${MY_PV}"

pkg_nofetch() {
	elog "Unity does not offer a stable public download URL for editor archives;"
	elog "they are gated behind Unity Hub / Unity ID."
	elog
	elog "Download the Linux editor tarball for ${MY_PV} (e.g. via Unity Hub's"
	elog "'Download Archive' page or Unity Hub itself) and place it at:"
	elog "  ${DISTDIR}/Unity-${MY_PV}.tar.xz"
}

src_install() {
	dodir "${DESTDIR}"
	cp -a Editor/. "${ED}${DESTDIR}"/ || die "cp failed"

	pax-mark m "${ED}${DESTDIR}/Unity"

	dosym -r "${DESTDIR}/Unity" "/usr/bin/unity-editor-${MY_PV}"
}

pkg_postinst() {
	elog "Installed as /usr/bin/unity-editor-${MY_PV}"
	elog "Run 'unity-editor-${MY_PV} -createProject <path>' or launch it directly"
	elog "to open Unity Hub-less project management."
}
