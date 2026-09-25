#!/usr/bin/env sh
set -eu
pkill -f "$HOME/.local/bin/twingate-tray" 2>/dev/null || true
rm -f "$HOME/.local/bin/twingate-tray"
rm -rf "${XDG_DATA_HOME:-$HOME/.local/share}/twingate-tray"
rm -f "${XDG_CONFIG_HOME:-$HOME/.config}/autostart/twingate-tray.desktop"
echo "Removed twingate-tray."
