#!/usr/bin/env bash
set -euo pipefail
url="$(curl -fsSL --retry 3 "https://api.github.com/repos/tenshou170/bottles-deflatpak/releases/latest" \
  | jq -r '.assets[] | select(.name | test("\\.noarch\\.rpm$")) | .browser_download_url' \
  | head -n1)"
[ -n "$url" ] || { echo "no matching rpm asset found"; exit 1; }
dnf install -y "$url"
echo "bottles-deflatpak.sh: installed $url"