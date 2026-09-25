#!/usr/bin/env sh
# Installs twingate-tray for the current user (no root needed).
set -eu
cd "$(dirname "$0")"

BIN="$HOME/.local/bin"
ICONS="${XDG_DATA_HOME:-$HOME/.local/share}/twingate-tray/icons"
AUTOSTART="${XDG_CONFIG_HOME:-$HOME/.config}/autostart"

mkdir -p "$BIN" "$ICONS" "$AUTOSTART"
install -m 755 twingate-tray "$BIN/twingate-tray"
install -m 644 icons/*.svg "$ICONS/"
sed "s|^Exec=.*|Exec=$BIN/twingate-tray|" twingate-tray.desktop > "$AUTOSTART/twingate-tray.desktop"

echo "Installed. Start it now with: $BIN/twingate-tray &"
echo "It will autostart on your next login."
