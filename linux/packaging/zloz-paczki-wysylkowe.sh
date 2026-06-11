#!/usr/bin/env bash
# Kopiuje zbudowane programy do folderów wysyłkowych w ~/Dokumenty i robi zipy.
set -e
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DOCS="$HOME/Dokumenty"

WIN10_SRC="$ROOT/dist/win10/win-unpacked"
WIN81_SRC="$ROOT/dist/win81/Break Base-win32-x64"
OUT10="$DOCS/break-base-windows"
OUT81="$DOCS/break-base-windows-8.1"

mkdir -p "$OUT10/data" "$OUT81/data"

cp "$ROOT/../break-base-windows/INSTRUKCJA.txt" "$OUT10/" 2>/dev/null || \
  cp "$DOCS/break-base-windows/INSTRUKCJA.txt" "$OUT10/" 2>/dev/null || true
cp "$ROOT/../break-base-windows-8.1/INSTRUKCJA.txt" "$OUT81/" 2>/dev/null || \
  cp "$DOCS/break-base-windows-8.1/INSTRUKCJA.txt" "$OUT81/" 2>/dev/null || true

if [ -f "$WIN10_SRC/Break Base.exe" ]; then
  rm -rf "$OUT10/Break Base"
  cp -a "$WIN10_SRC" "$OUT10/Break Base"
  echo "OK Win10+: $OUT10/Break Base/"
else
  echo "Brak buildu Win10+ — uruchom: ./packaging/build-win10.sh"
fi

if [ -f "$WIN81_SRC/Break Base.exe" ]; then
  rm -rf "$OUT81/Break Base"
  cp -a "$WIN81_SRC" "$OUT81/Break Base"
  echo "OK Win8.1: $OUT81/Break Base/"
else
  echo "Brak buildu Win8.1 — uruchom: ./packaging/build-win81.sh"
fi

python3 - <<'PY'
import zipfile, os
docs = os.path.expanduser("~/Dokumenty")
for folder, zname in [("break-base-windows", "break-base-windows.zip"), ("break-base-windows-8.1", "break-base-windows-8.1.zip")]:
    src = os.path.join(docs, folder)
    zpath = os.path.join(docs, zname)
    if not os.path.isdir(src):
        continue
    with zipfile.ZipFile(zpath, "w", zipfile.ZIP_DEFLATED) as zf:
        for root, _, files in os.walk(src):
            for f in files:
                fp = os.path.join(root, f)
                zf.write(fp, os.path.join(folder, os.path.relpath(fp, src)))
    print(f"Zip: {zpath} ({os.path.getsize(zpath)//1024//1024} MB)")
PY

echo "Gotowe."
