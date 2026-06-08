#!/bin/bash
set -euo pipefail

APP="/Applications/eDEX-UI.app"
ASAR="$APP/Contents/Resources/app.asar"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
CONFIG_DIR="$HOME/Library/Application Support/eDEX-UI"

if [[ ! -d "$APP" ]]; then
  echo "Error: no se encontró eDEX-UI en $APP"
  echo "Instala eDEX-UI v2.2.8 desde GitHub Releases primero."
  exit 1
fi

osascript -e 'quit app "eDEX-UI"' 2>/dev/null || true
sleep 2

mkdir -p "$CONFIG_DIR/themes"
cp "$ROOT/config/settings.json" "$CONFIG_DIR/settings.json"
cp "$ROOT/config/tron-theme.json" "$CONFIG_DIR/themes/tron.json"

if [[ -f "$ASAR" && ! -f "${ASAR}.backup-secure-ui" ]]; then
  cp "$ASAR" "${ASAR}.backup-secure-ui"
fi

TMP="$(mktemp -d)"
npx --yes asar extract "$ASAR" "$TMP"
rsync -a --exclude 'node_modules' "$ROOT/app-source/" "$TMP/"
npx --yes asar pack "$TMP" "$ASAR"
rm -rf "$TMP"

echo "Secure-UI aplicado. Abre la app con: open -a \"eDEX-UI\""
