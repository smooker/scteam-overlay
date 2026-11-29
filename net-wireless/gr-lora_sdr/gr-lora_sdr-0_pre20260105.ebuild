# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2
#
# SCteam: our own ebuild, pinned to upstream commit 862746d (2026-01-05, the
# last on master; upstream has no tags). The main tree has none; GURU has only
# a live 9999 (read for reference, not used). qsoapy's Meshtastic decoder links
# libgnuradio-lora_sdr; with this package it needs no LORA_SDR_DIR.
#
# 862746d's gnuradio-lora_sdrConfig.cmake includes "...Target.cmake" while the
# build installs "...Targets.cmake"; src_prepare fixes the name so
# find_package(gnuradio-lora_sdr) works. Python/GRC blocks and the Doxygen
# docs are off: the C++ library and headers are all qsoapy uses.

EAPI=8

inherit cmake git-r3

DESCRIPTION="GNU Radio SDR implementation of a LoRa transceiver"
HOMEPAGE="https://github.com/tapparelj/gr-lora_sdr"
EGIT_REPO_URI="https://github.com/tapparelj/gr-lora_sdr.git"
EGIT_COMMIT="862746dd1cf635c9c8a4bfbaa2c3a0ec3a5306c9"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"

DEPEND=">=net-wireless/gnuradio-3.10:="
RDEPEND="${DEPEND}"

src_prepare() {
	sed -i 's/gnuradio-lora_sdrTarget\.cmake/gnuradio-lora_sdrTargets.cmake/' \
		cmake/Modules/gnuradio-lora_sdrConfig.cmake || die
	cmake_src_prepare
}

src_configure() {
	local mycmakeargs=(
		-DENABLE_PYTHON=OFF
		-DENABLE_GRC=OFF
		-DENABLE_DOXYGEN=OFF
		-DENABLE_TESTING=OFF
	)
	cmake_src_configure
}
