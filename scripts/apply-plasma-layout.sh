#!/usr/bin/env bash
set -euo pipefail

if ! command -v lookandfeeltool >/dev/null 2>&1; then
  echo "lookandfeeltool is unavailable; install the Plasma workspace first." >&2
  exit 1
fi

lookandfeeltool --resetLayout --apply org.fedomac.desktop
