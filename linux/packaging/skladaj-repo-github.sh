#!/usr/bin/env bash
# Składa czyste repozytorium ~/Dokumenty/break-base/ pod GitHub.
# Twoja kopia robocza (break-base-electron) zostaje osobno — z bazą i node_modules.
set -e
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
REPO="$HOME/Dokumenty/break-base"
LINUX="$REPO/linux"
DOCS="$HOME/Dokumenty"

mkdir -p "$LINUX" "$REPO/releases" "$REPO/windows-10/data" "$REPO/windows-8.1/data"

echo "→ linux/ (źródła, bez node_modules, dist, Twojej bazy)"
rsync -a --delete \
  --exclude node_modules \
  --exclude dist \
  --exclude 'packaging/win81/stage' \
  --exclude .git \
  --exclude 'data/*.json' \
  --exclude config.json \
  --exclude README.md \
  --exclude LICENSE \
  --exclude .gitignore \
  --exclude .gitattributes \
  "$ROOT/" "$LINUX/"

mkdir -p "$LINUX/data"
touch "$LINUX/data/.gitkeep"

cp "$ROOT/packaging/INSTRUKCJA-windows-10.txt" "$REPO/windows-10/INSTRUKCJA.txt"
cp "$ROOT/packaging/INSTRUKCJA-windows-8.1.txt" "$REPO/windows-8.1/INSTRUKCJA.txt"
touch "$REPO/windows-10/data/.gitkeep" "$REPO/windows-8.1/data/.gitkeep"

echo "→ releases/ (zipy — tylko lokalnie, wgraj na GitHub Releases)"
for z in break-base-windows.zip break-base-windows-8.1.zip; do
  if [ -f "$DOCS/$z" ]; then
    cp -f "$DOCS/$z" "$REPO/releases/$z"
  fi
done

echo "Gotowe: $REPO"
du -sh "$REPO" "$REPO/linux" "$REPO/releases" 2>/dev/null || true
