# Copyright 2026 SCteam
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop xdg

MY_P="firefox-alsa-${PV}.en-US.linux-x86_64"

DESCRIPTION="Firefox ESR built by SCteam from the Mozilla source: ALSA only, no PulseAudio"
HOMEPAGE="https://www.mozilla.org/firefox/"
SRC_URI="${MY_P}.tar.xz"
S="${WORKDIR}/firefox"

LICENSE="MPL-2.0 GPL-2 LGPL-2.1"
SLOT="0"
KEYWORDS="-* amd64"
RESTRICT="fetch mirror strip"

RDEPEND="
	>=app-accessibility/at-spi2-core-2.46.0:2
	>=dev-libs/glib-2.26:2
	media-libs/alsa-lib
	media-libs/fontconfig
	>=media-libs/freetype-2.4.10
	sys-apps/dbus
	virtual/freedesktop-icon-theme
	>=x11-libs/cairo-1.10[X]
	x11-libs/gdk-pixbuf:2
	>=x11-libs/gtk+-3.11:3[X]
	x11-libs/libX11
	x11-libs/libXcomposite
	x11-libs/libXcursor
	x11-libs/libXdamage
	x11-libs/libXext
	x11-libs/libXfixes
	x11-libs/libXi
	x11-libs/libXrandr
	x11-libs/libXrender
	x11-libs/libxcb
	>=x11-libs/pango-1.22.0
	!www-client/firefox-bin:rapid
	!www-client/firefox-bin:esr
"

QA_PREBUILT="opt/firefox/*"

pkg_nofetch() {
	einfo "${MY_P}.tar.xz is the SCteam build of Firefox ${PV} ESR"
	einfo "(mozconfig: --enable-audio-backends=alsa). Put it into your DISTDIR."
}

src_install() {
	local home=/opt/firefox

	dodir /opt
	cp -a "${S}" "${ED}${home}" || die

	insinto ${home}/browser/defaults/preferences
	newins "${FILESDIR}"/all-scteam.js all-scteam.js

	insinto ${home}/distribution
	newins "${FILESDIR}"/policies.json policies.json

	newbin "${FILESDIR}"/firefox-bin.sh firefox-bin

	local size
	for size in 16 32 48 64 128; do
		newicon -s ${size} "${S}"/browser/chrome/icons/default/default${size}.png firefox-bin.png
	done
	newicon "${S}"/browser/chrome/icons/default/default48.png firefox-bin.png

	domenu "${FILESDIR}"/firefox-bin.desktop
}
