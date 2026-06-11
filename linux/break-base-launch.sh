#!/usr/bin/env bash
# Uruchamia Break Base bez terminala (menu aplikacji / skrót Hyprland).
cd "$(dirname "$0")" || exit 1

unset ELECTRON_RUN_AS_NODE

ELECTRON_BIN="$PWD/node_modules/electron/dist/electron"

if [ ! -x "$ELECTRON_BIN" ]; then
  if ! command -v npm >/dev/null 2>&1; then
    notify-send "Break Base" "Brak npm. W terminalu: sudo pacman -S nodejs npm" 2>/dev/null || true
    exit 1
  fi
  npm install --no-fund --no-audit --silent 2>/dev/null
  if [ ! -x "$ELECTRON_BIN" ] && [ -f node_modules/electron/install.js ]; then
    node node_modules/electron/install.js 2>/dev/null
    printf 'electron' > node_modules/electron/path.txt 2>/dev/null
  fi
fi

if [ ! -x "$ELECTRON_BIN" ]; then
  notify-send "Break Base" "Nie udało się uruchomić. Odpal raz: cd ~/Dokumenty/break-base-electron && npm install" 2>/dev/null || true
  exit 1
fi

# exec = po zamknięciu okna proces się kończy (nic nie zostaje w tle)
exec "$ELECTRON_BIN" .
