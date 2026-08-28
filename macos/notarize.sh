#!/usr/bin/env bash
# Notarize and staple the GitHub .app (Developer ID). Requires notarytool credentials.
#   xcrun notarytool store-credentials grld-notary --apple-id YOU --team-id G34SYM3XGA
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
PRODUCT_NAME="Grok Rate Limit Display"
APP_DIR="$ROOT/dist/${PRODUCT_NAME}.app"
ZIP="$ROOT/dist/${PRODUCT_NAME}-notarize.zip"
PROFILE="${NOTARY_PROFILE:-grld-notary}"

if [[ ! -d "$APP_DIR" ]]; then
  echo "Missing $APP_DIR — run ./build.sh first" >&2
  exit 1
fi

echo "Zipping for notary…"
rm -f "$ZIP"
ditto -c -k --keepParent "$APP_DIR" "$ZIP"

echo "Submitting to notarytool (profile: $PROFILE)…"
xcrun notarytool submit "$ZIP" --keychain-profile "$PROFILE" --wait
xcrun stapler staple "$APP_DIR"
xcrun stapler validate "$APP_DIR"
spctl --assess --verbose --type install "$APP_DIR" || \
  spctl --assess --verbose --type execute "$APP_DIR" || true
rm -f "$ZIP"
echo "Notarized + stapled: $APP_DIR"
