#!/usr/bin/env bash
set -euo pipefail

APP="/Applications/eDEX-UI.app"
ASAR="$APP/Contents/Resources/app.asar"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SOURCE="$ROOT/app-source"
CONFIG="$ROOT/config"

if [[ ! -d "$APP" ]]; then
  echo "Instala eDEX-UI v2.2.8 en /Applications antes de continuar."
  exit 1
fi

osascript -e 'quit app "eDEX-UI"' 2>/dev/null || true
sleep 2

cp "$ASAR" "${ASAR}.backup-$(date +%Y%m%d%H%M%S)"
npx --yes asar pack "$SOURCE" "$ASAR"

mkdir -p "$HOME/Library/Application Support/eDEX-UI/themes"
cp "$CONFIG/settings.json" "$HOME/Library/Application Support/eDEX-UI/settings.json"
cp "$CONFIG/tron-theme.json" "$HOME/Library/Application Support/eDEX-UI/themes/tron.json"

echo "SECURECORP instalado. Abre la app con: open -a eDEX-UI"
