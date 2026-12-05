# Fedomac OS

A Fedora based desktop concept using KDE Plasma, with a macOS inspired top bar, dock first workflow, and a small custom icon family. This is an independent community remix and is not affiliated with Apple or the Fedora Project.

## Current direction

- Fedora KDE Plasma as the desktop foundation.
- A dark graphite and warm amber visual identity with a centered Fedomac mark.
- macOS inspired navigation: a slim top panel, centered bottom dock, left-side window controls, custom wallpaper, graphite/amber color scheme, Plasma Style, Global Theme, and Fedomac app icons.
- Project Utanium is included as a system-installed Electron app. The Kickstart pins its Fedora x86_64 RPM release and verifies the SHA-256 digest before installing. The app is launched from the Applications menu or with `utanium`.

## Files

- `fedomac.ks` is a Kickstart starting point for a Fedora KDE installation.
- `branding/` contains the Fedomac wallpaper, KDE Global Theme, Plasma Style, and custom application icons.
- `config/fedomac-colors.colors` is a KDE color scheme.
- `scripts/install-branding.sh` installs the artwork and schedules the custom Plasma layout at first login.
- `scripts/apply-plasma-layout.sh` applies the top bar, centered dock, and wallpaper to the current Plasma session.
- `scripts/build-iso.sh` builds a Fedora 45 x86_64 network installer ISO using `mkksiso` from Fedora’s `lorax` package.
- `.github/workflows/build-iso.yml` builds on changes to the OS configuration or on manual dispatch, then uploads the ISO and SHA-256 file as a 14-day Actions artifact.
- Project Utanium source: [kool-os/project-utanium](https://github.com/kool-os/project-utanium). The Kickstart currently pins version `2026.17.0` for Fedora 45 x86_64; bump its URL and digest when you choose a newer release.

## Download

- Website: https://kool-os.github.io/fedomac-os/
- ISO hosting: GitHub Releases (the ISO is too large for GitHub Pages).
- After a successful ISO build, run **Publish Fedomac ISO release** in Actions with that build run ID. The download site points to the latest published release.

## Build status

The Kickstart installs Fedora KDE, Utanium, and the Fedomac artwork. The first Plasma login applies a slim top panel, centered bottom dock, custom wallpaper, and graphite/amber color scheme. You can apply the layout again in an existing session with `scripts/apply-plasma-layout.sh`; this resets the current Plasma panels and applies the Fedomac layout.

Build the installer ISO on Fedora 45 x86_64 with `sudo dnf install lorax` followed by `sudo scripts/build-iso.sh`. On GitHub, run **Build Fedomac OS ISO** from the Actions tab or push changes to `main`; download the ISO and checksum from the completed run’s artifacts. The current Utanium RPM is a 95 MB Fedora 45 x86_64 release and installs during Kickstart post-installation, so the installer needs internet access. The Kickstart release and digest must be updated when you move beyond Fedora 45 or Utanium 2026.17.0.

## Branding

Use the artwork as original Fedomac branding. Do not use Apple's logo or copy macOS assets. The desktop can borrow broad interaction patterns while keeping its own name, icons, and visual details.
