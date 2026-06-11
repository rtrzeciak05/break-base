#!/usr/bin/env bash
# Buduje folder Break Base dla Windows 8.1 (Electron 22)
set -e
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
STAGE="$ROOT/packaging/win81/stage"
OUT="$ROOT/dist/win81/Break Base-win32-x64"
WINZIP=$(find "$HOME/.cache/electron" -name "electron-v22.3.27-win32-x64.zip" 2>/dev/null | head -1)

echo "Przygotowuję katalog build..."
rm -rf "$STAGE"
mkdir -p "$STAGE"
cp -r "$ROOT/src" "$ROOT/app" "$ROOT/assets" "$STAGE/"
cp "$ROOT/packaging/win81/package.json" "$STAGE/"

cd "$STAGE"
echo "Instaluję Electron 22 (do pobrania zip)..."
unset ELECTRON_RUN_AS_NODE
npm install --no-fund --no-audit --silent 2>/dev/null || npm install --no-fund --no-audit
npm approve-scripts electron 2>/dev/null || true
node node_modules/electron/install.js 2>/dev/null || true

if [ -z "$WINZIP" ] || [ ! -f "$WINZIP" ]; then
  echo "Pobieram win32 Electron 22..."
  node -e "require('@electron/get').downloadArtifact({version:'22.3.27',platform:'win32',arch:'x64',artifactName:'electron'}).then(p=>console.log(p))"
  WINZIP=$(find "$HOME/.cache/electron" -name "electron-v22.3.27-win32-x64.zip" | head -1)
fi

if [ ! -f "$WINZIP" ]; then
  echo "Brak zip Windows Electron. Uruchom na Windows: npm run pack w packaging/win81/stage"
  exit 1
fi

echo "Składam paczkę Windows 8.1..."
rm -rf "$OUT"
mkdir -p "$OUT/resources/app"
unzip -q "$WINZIP" -d "$OUT"
if [ -f "$OUT/electron.exe" ]; then
  mv "$OUT/electron.exe" "$OUT/Break Base.exe"
fi
cp -r "$STAGE/src" "$STAGE/app" "$STAGE/assets" "$STAGE/package.json" "$OUT/resources/app/"

mkdir -p "$ROOT/dist/win81/data"
echo ""
echo "Gotowe: $OUT"
echo "Rozmiar: $(du -sh "$OUT" | cut -f1)"
echo "Na Windows: skopiuj cały folder + utwórz data\\ obok .exe"
