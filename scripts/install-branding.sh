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
LOOK_AND_FEEL_DIR=/usr/share/plasma/look-and-feel/org.fedomac.desktop
PLASMA_STYLE_DIR=/usr/share/plasma/desktoptheme/Fedomac

install -d "$THEME_DIR/apps/scalable" "$WALLPAPER_DIR" "$COLOR_DIR" "$LOOK_AND_FEEL_DIR/contents/layouts" "$LOOK_AND_FEEL_DIR/contents/colors" "$PLASMA_STYLE_DIR" /etc/xdg /etc/skel/.config/autostart
install -m 644 "$ROOT/branding/index.theme" "$THEME_DIR/index.theme"
install -m 644 "$ROOT/branding/apps/scalable/"*.svg "$THEME_DIR/apps/scalable/"
install -m 644 "$ROOT/branding/wallpaper.svg" "$WALLPAPER_DIR/fedomac.svg"
install -m 644 "$ROOT/config/fedomac-colors.colors" "$COLOR_DIR/Fedomac-Amber.colors"
install -m 644 "$ROOT/branding/look-and-feel/org.fedomac.desktop/metadata.json" "$LOOK_AND_FEEL_DIR/metadata.json"
install -m 644 "$ROOT/branding/look-and-feel/org.fedomac.desktop/contents/layouts/org.kde.plasma.desktop-layout.js" "$LOOK_AND_FEEL_DIR/contents/layouts/org.kde.plasma.desktop-layout.js"
install -m 644 "$ROOT/branding/look-and-feel/org.fedomac.desktop/contents/defaults" "$LOOK_AND_FEEL_DIR/contents/defaults"
install -m 644 "$ROOT/branding/look-and-feel/org.fedomac.desktop/contents/colors/Fedomac-Amber.colors" "$LOOK_AND_FEEL_DIR/contents/colors/Fedomac-Amber.colors"
install -m 644 "$ROOT/branding/plasma-style/Fedomac/metadata.json" "$PLASMA_STYLE_DIR/metadata.json"
install -m 644 "$ROOT/branding/plasma-style/Fedomac/plasmarc" "$PLASMA_STYLE_DIR/plasmarc"
install -m 644 "$ROOT/branding/plasma-style/Fedomac/colors" "$PLASMA_STYLE_DIR/colors"

# Set defaults for new Plasma sessions without replacing unrelated system settings.
cat > /etc/xdg/kdeglobals <<'KDEGLOBALS'
[General]
ColorScheme=Fedomac Amber

[KDE]
LookAndFeelPackage=org.fedomac.desktop
widgetStyle=Breeze

[Icons]
Theme=Fedomac
KDEGLOBALS

cat > /etc/skel/.config/autostart/fedomac-first-login.desktop <<'DESKTOP'
[Desktop Entry]
Type=Application
Name=Fedomac Desktop Setup
Comment=Apply the Fedomac Plasma layout at first login
Exec=/usr/local/bin/fedomac-apply-layout-once
X-KDE-autostart-after=panel
DESKTOP
install -m 755 "$ROOT/scripts/apply-plasma-layout.sh" /usr/local/bin/fedomac-apply-layout
cat > /usr/local/bin/fedomac-apply-layout-once <<'ONCE'
#!/usr/bin/env bash
set -euo pipefail
if [[ -e "$HOME/.config/fedomac-layout-applied" ]]; then exit 0; fi
/usr/local/bin/fedomac-apply-layout
install -D /dev/null "$HOME/.config/fedomac-layout-applied"
rm -f "$HOME/.config/autostart/fedomac-first-login.desktop"
ONCE
chmod 755 /usr/local/bin/fedomac-apply-layout-once

cat <<'DONE'
Fedomac artwork installed. The Fedomac Plasma layout will apply at the new user's first login.
To apply it manually in an existing Plasma session, run: fedomac-apply-layout
DONE
