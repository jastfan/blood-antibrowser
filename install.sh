#!/usr/bin/env sh
set -eu

VERSION="${BLOOD_ANTIBROWSER_VERSION:-v0.1.0}"
INSTALL_DIR="${BLOOD_ANTIBROWSER_INSTALL_DIR:-$HOME/.local/bin}"
OS="$(uname -s | tr '[:upper:]' '[:lower:]')"
ARCH="$(uname -m)"

case "$OS" in
  linux) ASSET="blood-antibrowser-linux-x86_64" ;;
  darwin) ASSET="blood-antibrowser-macos-${ARCH}" ;;
  *) echo "Unsupported OS: $OS (use install.ps1 on Windows)" >&2; exit 1 ;;
esac

mkdir -p "$INSTALL_DIR"
URL="https://github.com/fondpeacecrazy/blood-antibrowser/releases/download/${VERSION}/${ASSET}"
echo "Downloading ${URL} -> ${INSTALL_DIR}/blood-antibrowser"
curl -fsSL "$URL" -o "${INSTALL_DIR}/blood-antibrowser"
chmod +x "${INSTALL_DIR}/blood-antibrowser"
echo "Installed: ${INSTALL_DIR}/blood-antibrowser"
echo "Run: blood-antibrowser doctor"
