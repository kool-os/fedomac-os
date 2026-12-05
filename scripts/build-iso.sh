#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT="${1:-$ROOT/build}"
FEDORA_RELEASE=45
BOOT_ISO_URL="https://download.fedoraproject.org/pub/fedora/linux/releases/${FEDORA_RELEASE}/Everything/x86_64/os/images/boot.iso"
BOOT_ISO="$OUT/Fedora-boot-x86_64-${FEDORA_RELEASE}.iso"
OUTPUT_ISO="$OUT/FedomacOS-${FEDORA_RELEASE}-x86_64.iso"

if [[ "$(uname -s)" != Linux ]]; then
  echo "Build the installer ISO on Linux." >&2
  exit 1
fi
if [[ "$(uname -m)" != x86_64 ]]; then
  echo "The current Fedora base and Utanium RPM target x86_64." >&2
  exit 1
fi
if ! command -v mkksiso >/dev/null 2>&1; then
  echo "mkksiso is missing. On Fedora, install the lorax package." >&2
  exit 1
fi
if [[ "${EUID}" -ne 0 ]]; then
  echo "Run the ISO build as root (for example, with sudo)." >&2
  exit 1
fi

mkdir -p "$OUT"
curl --fail --location --show-error --silent "$BOOT_ISO_URL" --output "$BOOT_ISO"
mkksiso --ks "$ROOT/fedomac.ks" "$BOOT_ISO" "$OUTPUT_ISO"
(
  cd "$OUT"
  sha256sum "$(basename "$OUTPUT_ISO")" > "$(basename "$OUTPUT_ISO").sha256"
)
echo "Built $OUTPUT_ISO"
