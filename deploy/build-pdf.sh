#!/usr/bin/env bash
# Regenerate the two PDF files from the live page after editing index.html
# Usage: sudo bash deploy/build-pdf.sh   (needs chromium or google-chrome)
set -euo pipefail
URL="${1:-https://ammar-resume.application-site.online}"
OUT="/var/www/ammar-resume/assets/pdf"
CHROME="$(command -v google-chrome || command -v chromium || command -v chromium-browser || true)"
[ -n "$CHROME" ] || { echo "Install chromium first:  sudo apt install chromium-browser"; exit 1; }
mkdir -p "$OUT"
for L in en ar; do
  U=$(echo "$L" | tr a-z A-Z)
  "$CHROME" --headless --disable-gpu --no-sandbox --no-pdf-header-footer --print-to-pdf-no-header \
    --virtual-time-budget=4000 --print-to-pdf="$OUT/Ammar-Aljamal-Resume-$U.pdf" "$URL/?lang=$L" 2>/dev/null
  echo "OK  $OUT/Ammar-Aljamal-Resume-$U.pdf"
done
chown www-data:www-data "$OUT"/*.pdf
