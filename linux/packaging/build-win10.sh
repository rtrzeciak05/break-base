#!/usr/bin/env bash
# Buduje portable .exe dla Windows 10/11 (Electron 34)
set -e
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

if [ ! -d node_modules/electron-builder ]; then
  echo "Instaluję electron-builder..."
  npm install --save-dev electron-builder@25.1.8
fi

unset ELECTRON_RUN_AS_NODE
npm run build:win

echo ""
OUT="$ROOT/dist/win10/win-unpacked"
if [ -f "$OUT/Break Base.exe" ]; then
  echo "Gotowe: $OUT"
  echo "Rozmiar: $(du -sh "$OUT" | cut -f1)"
  echo "Na Windows: skopiuj cały folder win-unpacked (+ folder data obok .exe)"
else
  echo "Build nieudany — na Archu czasem brakuje wine (portable)."
  echo "Spróbuj: npm run build:win  (target: folder dir, bez wine)"
fi
