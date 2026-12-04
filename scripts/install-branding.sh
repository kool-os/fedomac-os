#!/usr/bin/env bash
set -euo pipefail

if [[ "${EUID}" -ne 0 ]]; then
  echo "Run this script as root." >&2
  exit 1
fi

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
THEME_DIR=/usr/share/icons/Fedomac
WALLPAPER_DIR=/usr/share/wallpapers/Fedomac/contents/images
COLOR_DIR=/usr/share/color-schemes

install -d "$THEME_DIR/apps/scalable" "$WALLPAPER_DIR" "$COLOR_DIR" /etc/xdg
install -m 644 "$ROOT/branding/index.theme" "$THEME_DIR/index.theme"
install -m 644 "$ROOT/branding/apps/scalable/"*.svg "$THEME_DIR/apps/scalable/"
install -m 644 "$ROOT/branding/wallpaper.svg" "$WALLPAPER_DIR/fedomac.svg"
install -m 644 "$ROOT/config/fedomac-colors.colors" "$COLOR_DIR/Fedomac-Amber.colors"

# Set defaults for new Plasma sessions without replacing unrelated system settings.
cat > /etc/xdg/kdeglobals <<'KDEGLOBALS'
[General]
ColorScheme=Fedomac Amber

[Icons]
Theme=Fedomac
KDEGLOBALS

cat <<'DONE'
Fedomac artwork installed.
Select the Fedomac Amber color scheme, Fedomac icon theme, and Fedomac wallpaper
in System Settings > Colors & Themes to apply them to the current desktop.
DONE
