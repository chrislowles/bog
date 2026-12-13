#!/usr/bin/env bash

# appimage-compat.sh
# Sourced by login shells (POSIX-compatible, so no shebang is needed).
# Environment tweaks so AppImages launch reliably. GUI launches get the same
# variables from /usr/lib/environment.d/60-appimage.conf.

if [ "$(id -u)" -ge 1000 ]; then
    export APPIMAGE_EXTRACT_AND_RUN=1
    export ELECTRON_OZONE_PLATFORM_HINT=auto
fi