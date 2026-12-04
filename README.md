# Fedomac OS

A Fedora based desktop concept using KDE Plasma, with a macOS inspired top bar, dock first workflow, and a small custom icon family. This is an independent community remix and is not affiliated with Apple or the Fedora Project.

## Current direction

- Fedora KDE Plasma as the desktop foundation.
- A dark graphite and warm amber visual identity with a centered Fedomac mark.
- macOS inspired navigation: a slim top panel, a bottom application dock, rounded surfaces, and familiar app icons.
- Project Utanium is included as a system-installed Electron app. The Kickstart pins its Fedora x86_64 RPM release and verifies the SHA-256 digest before installing. The app is launched from the Applications menu or with `utanium`.

## Files

- `fedomac.ks` is a Kickstart starting point for a Fedora KDE installation.
- `branding/` contains original Fedomac SVG artwork and a starter icon theme.
- `config/fedomac-colors.colors` is a KDE color scheme.
- `scripts/install-branding.sh` installs the artwork and sets Plasma defaults for new users.
- Project Utanium source: [kool-os/project-utanium](https://github.com/kool-os/project-utanium). The Kickstart currently pins version `2026.17.0` for Fedora 45 x86_64; bump its URL and digest when you choose a newer release.

## Build status

This is the first public project scaffold, not a bootable ISO yet. Install the KDE desktop with the Kickstart, then run `sudo scripts/install-branding.sh` to install Fedomac artwork. The artwork script sets theme and color defaults; the macOS inspired dock and top panel layout still need Plasma provisioning.

The current Utanium RPM is a 95 MB Fedora 45 x86_64 release and installs during Kickstart post-installation, so the installer needs internet access. The Kickstart release and digest must be updated when you move beyond Fedora 45 or Utanium 2026.17.0.

## Branding

Use the artwork as original Fedomac branding. Do not use Apple's logo or copy macOS assets. The desktop can borrow broad interaction patterns while keeping its own name, icons, and visual details.
