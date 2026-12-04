#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT="${1:-$ROOT/build}"

if [[ "$(uname -s)" != Linux ]]; then
  echo "Build the ISO on a Fedora Linux host." >&2
  exit 1
fi
if [[ "$(uname -m)" != x86_64 ]]; then
  echo "The current Fedomac Kickstart and Utanium RPM target x86_64." >&2
  exit 1
fi
if ! command -v livemedia-creator >/dev/null 2>&1; then
  echo "livemedia-creator is missing. On Fedora, install the lorax package." >&2
  exit 1
fi

mkdir -p "$OUT"
sudo livemedia-creator \
  --make-iso \
  --no-virt \
  --ks "$ROOT/fedomac.ks" \
  --resultdir "$OUT" \
  --project FedomacOS \
  --volid FedomacOS-45 \
  --iso-only \
  --iso-name FedomacOS-45-x86_64.iso \
  --releasever 45 \
  --macboot
