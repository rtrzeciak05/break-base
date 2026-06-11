#!/usr/bin/env bash
# Dodaje Break Base do menu aplikacji (wofi / rofi / Hyprland itp.) — uruchom raz.
set -e
APP_DIR="$(cd "$(dirname "$0")" && pwd)"
DESKTOP_DIR="$HOME/.local/share/applications"
DESKTOP_FILE="$DESKTOP_DIR/break-base.desktop"

chmod +x "$APP_DIR/break-base-launch.sh"

mkdir -p "$DESKTOP_DIR"

cat > "$DESKTOP_FILE" << EOF
[Desktop Entry]
Version=1.0
Type=Application
Name=Break Base
GenericName=Baza rozrywki
Comment=Filmy, książki i gry — osobista baza
Exec=$APP_DIR/break-base-launch.sh
Icon=$APP_DIR/assets/icon.png
Terminal=false
StartupNotify=true
Categories=Office;Utility;
Keywords=filmy;książki;gry;baza;kinematografia;
EOF

if command -v update-desktop-database >/dev/null 2>&1; then
  update-desktop-database "$DESKTOP_DIR" 2>/dev/null || true
fi

echo "Gotowe: Break Base jest w menu aplikacji."
echo "Szukaj: „Break Base” (jak Cursor, Steam, Zen…)"
echo "Plik: $DESKTOP_FILE"
