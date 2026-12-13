#!/usr/bin/env bash
# Renders slides/slides.html into images/*.png (1600×1000) with headless Google Chrome,
# and copies the real app screenshots used as images 6 and 7.
# Usage:  bash render-images.sh      (run from anywhere)
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
OUT="$HERE/images"
CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
PROFILE="$(mktemp -d)"
trap 'rm -rf "$PROFILE"' EXIT
mkdir -p "$OUT"

render() { # <slide-id> <output-file>
  "$CHROME" --headless=new --disable-gpu --hide-scrollbars --user-data-dir="$PROFILE" \
    --window-size=1600,1000 --virtual-time-budget=5000 \
    --screenshot="$OUT/$2" "file://$HERE/slides/slides.html#$1" >/dev/null 2>&1
  echo "  ✓ images/$2"
}

render architecture 1-architecture.png
render database     2-database-schema.png
render api          3-api-endpoints.png
render request      4-request-response.png
render code         5-code-sample.png

# Real UI screenshots (captured from the running app for the frontend portfolio).
SHOTS="$HERE/../portfolio/assets/screenshots"
cp "$SHOTS/desktop-merchant-analytics.png" "$OUT/6-dashboard.png" && echo "  ✓ images/6-dashboard.png"
cp "$SHOTS/desktop-catalog.png"            "$OUT/7-storefront.png" && echo "  ✓ images/7-storefront.png"
