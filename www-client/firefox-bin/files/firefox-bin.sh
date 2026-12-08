#!/bin/sh
# SCteam Firefox (ALSA only). Same entry point as Gentoo's firefox-bin.
export MOZ_APP_LAUNCHER=/usr/bin/firefox-bin
export MOZ_ALLOW_DOWNGRADE=1
exec /opt/firefox/firefox "$@"
