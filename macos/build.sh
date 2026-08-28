#!/usr/bin/env bash
# Build "Grok Rate Limit Display.app" for GitHub (Developer ID + notarize).
# Keeps Buy Me a Coffee / X Subscribe. Not the Mac App Store binary.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
PRODUCT_NAME="Grok Rate Limit Display"
EXEC_NAME="GRLD"
BUNDLE_ID="com.blankspeaker.GRLD"
APP_DIR="$ROOT/dist/${PRODUCT_NAME}.app"
CONTENTS="$APP_DIR/Contents"
MACOS="$CONTENTS/MacOS"
RES="$CONTENTS/Resources"
ENTITLEMENTS="$ROOT/GRLD-Direct.entitlements"
TEAM="G34SYM3XGA"

# Prefer Developer ID (Gatekeeper). Fall back only for local --dev builds.
DEV_ID_IDENTITY="$(security find-identity -v -p codesigning 2>/dev/null \
  | awk -F'"' '/Developer ID Application/ { print $2; exit }')"

rm -rf "$APP_DIR"
mkdir -p "$MACOS" "$RES"

echo "Compiling ${PRODUCT_NAME}…"
swiftc -O \
  -target arm64-apple-macos13.0 \
  -sdk "$(xcrun --show-sdk-path)" \
  -framework AppKit -framework Foundation -framework Security -framework ServiceManagement \
  -framework UniformTypeIdentifiers \
  -o "$MACOS/$EXEC_NAME" \
  "$ROOT/Sources/"*.swift

cp "$ROOT/Info.plist" "$CONTENTS/Info.plist"
cp "$ROOT/Resources/GaugeLogo.png" "$RES/GaugeLogo.png"
if [[ -f "$ROOT/Resources/DisclaimerIcon.png" ]]; then
  cp "$ROOT/Resources/DisclaimerIcon.png" "$RES/DisclaimerIcon.png"
fi
if [[ -f "$ROOT/Resources/AppIcon.icns" ]]; then
  cp "$ROOT/Resources/AppIcon.icns" "$RES/AppIcon.icns"
fi
chmod +x "$MACOS/$EXEC_NAME"

# codesign --deep is deprecated; sign the bundle after contents are in place.
if [[ "${1:-}" == "--dev" ]]; then
  echo "Signing ad-hoc (local debug)…"
  codesign --force --sign - --identifier "$BUNDLE_ID" "$APP_DIR"
elif [[ -n "${DEV_ID_IDENTITY:-}" ]]; then
  echo "Signing with ${DEV_ID_IDENTITY}…"
  codesign --force --options runtime --timestamp \
    --identifier "$BUNDLE_ID" \
    --entitlements "$ENTITLEMENTS" \
    --sign "$DEV_ID_IDENTITY" \
    "$APP_DIR"
  codesign --verify --verbose=2 "$APP_DIR"
else
  echo "No Developer ID Application certificate in the keychain." >&2
  echo "Xcode → Settings → Accounts → G34SYM3XGA → Manage Certificates → Developer ID Application" >&2
  echo "Or pass --dev for an unsigned local build." >&2
  exit 1
fi

echo "Built: $APP_DIR"

case "${1:-}" in
  --package) "$ROOT/package.sh" ;;
  --notarize)
    "$ROOT/notarize.sh"
    "$ROOT/package.sh"
    ;;
esac
