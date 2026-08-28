# GRLD — macOS source (GitHub signed / notarized)

**Version 1.0.6** · Same app as [@blankspeaker](https://github.com/blankspeaker/Grok-Rate-Limit-Display)’s MIT original, including Buy Me a Coffee and X Subscribe.

This branch is **not** the Mac App Store binary. Gatekeeper is fixed with **Developer ID + notarization**. Bundle ID stays `com.blankspeaker.GRLD` so existing installs and auto-update can replace the unsigned DMG.

Signed by Pierce Wetter (team `G34SYM3XGA`). Original author remains blankspeaker.

## Requirements

- macOS 13+
- Apple Silicon (arm64)
- **Developer ID Application** certificate (Xcode → Settings → Accounts → Manage Certificates)
- Notary credentials once: `xcrun notarytool store-credentials grld-notary --apple-id YOU --team-id G34SYM3XGA`

## Release (signed + notarized DMG/zip)

```bash
cd macos
./build.sh --notarize
# → dist/Grok Rate Limit Display.app (stapled)
# → dist/GRLD-macOS-arm64.zip
# → dist/GRLD-macOS-arm64.dmg

cp dist/GRLD-macOS-arm64.{zip,dmg} ../Binaries/
# edit ../Binaries/mac-latest.json → "version": "1.0.6"
```

Auto-update still reads blankspeaker’s `Binaries/mac-latest.json` until he points that file at the new zip. The updater **does not** ad-hoc resign (that would strip Developer ID).

## Local debug (ad-hoc)

```bash
cd macos
./build.sh --dev
open "dist/Grok Rate Limit Display.app"
```
