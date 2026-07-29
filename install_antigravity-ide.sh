#!/usr/bin/env bash

set -euo pipefail

DOWNLOAD_PAGE="https://antigravity.google/download"
INSTALL_DIR="/opt/antigravity-ide"
BIN_LINK="/usr/local/bin/antigravity-ide"
DESKTOP_FILE="/usr/share/applications/antigravity-ide.desktop"

if [ "$EUID" -ne 0 ]; then
  echo "Error: Run this script with root privileges (sudo)." >&2
  exit 1
fi

echo "Fetching download page..."
HTML_CONTENT=$(curl -sL --compressed -A "Mozilla/5.0 (X11; Linux x86_64)" "$DOWNLOAD_PAGE" | tr -d '\0')

if [ -z "$HTML_CONTENT" ]; then
  echo "Error: Empty response from ${DOWNLOAD_PAGE}" >&2
  exit 1
fi

DOWNLOAD_PATH=$(echo "$HTML_CONTENT" | grep -oiE 'href="[^"]*linux-x64/[^"]*ide[^"]*"' | head -n 1 | cut -d'"' -f2 || true)

if [ -z "$DOWNLOAD_PATH" ]; then
  DOWNLOAD_PATH=$(echo "$HTML_CONTENT" | grep -oiE 'https?://[^"]*linux-x64/[^"]*ide[^"]*\.tar\.gz' | head -n 1 || true)
fi

if [ -z "$DOWNLOAD_PATH" ] || ! echo "$DOWNLOAD_PATH" | grep -qi "ide"; then
  echo "Error: Failed to find an explicit IDE download link on ${DOWNLOAD_PAGE}." >&2
  exit 1
fi

if [[ "$DOWNLOAD_PATH" =~ ^/ ]]; then
  DOWNLOAD_URL="https://antigravity.google${DOWNLOAD_PATH}"
else
  DOWNLOAD_URL="$DOWNLOAD_PATH"
fi

echo "Found IDE download link: ${DOWNLOAD_URL}"

TMP_DIR=$(mktemp -d)
trap 'rm -rf "$TMP_DIR"' EXIT

TARBALL_PATH="${TMP_DIR}/antigravity-ide.tar.gz"
echo "Downloading tarball..."
curl -sSL -A "Mozilla/5.0 (X11; Linux x86_64)" "$DOWNLOAD_URL" -o "$TARBALL_PATH"

echo "Extracting archive..."
EXTRACT_DIR="${TMP_DIR}/extracted"
mkdir -p "$EXTRACT_DIR"
tar -xzf "$TARBALL_PATH" -C "$EXTRACT_DIR"

CONTENT_DIR=$(find "$EXTRACT_DIR" -maxdepth 1 -mindepth 1 -type d | head -n 1)
if [ -z "$CONTENT_DIR" ]; then
  CONTENT_DIR="$EXTRACT_DIR"
fi

if [ ! -f "${CONTENT_DIR}/antigravity-ide" ]; then
  echo "Error: Extracted package does not contain 'antigravity-ide' binary." >&2
  exit 1
fi

echo "Installing to ${INSTALL_DIR}..."
rm -rf "$INSTALL_DIR"
mkdir -p "$INSTALL_DIR"
cp -r "$CONTENT_DIR"/* "$INSTALL_DIR"/

# Configure Chromium sandbox permissions
if [ -f "${INSTALL_DIR}/chrome-sandbox" ]; then
  chown root:root "${INSTALL_DIR}/chrome-sandbox"
  chmod 4755 "${INSTALL_DIR}/chrome-sandbox"
fi

ln -sf "${INSTALL_DIR}/antigravity-ide" "$BIN_LINK"
chmod +x "${INSTALL_DIR}/antigravity-ide"
chmod +x "$BIN_LINK"

cat <<EOF > "$DESKTOP_FILE"
[Desktop Entry]
Name=Antigravity IDE
Exec=${BIN_LINK}
Type=Application
Categories=Development;IDE;
Terminal=false
EOF

echo "Installation complete. Binary linked to ${BIN_LINK}."
