# GRLD — macOS source (Mac App Store edition)

**Version 1.0.6** · Menu bar app for weekly SuperGrok usage.

This tree is the **Twinforces Mac App Store fork** of [@blankspeaker](https://github.com/blankspeaker/Grok-Rate-Limit-Display)’s MIT-licensed original.

- Original: [blankspeaker/Grok-Rate-Limit-Display](https://github.com/blankspeaker/Grok-Rate-Limit-Display)
- Bundle ID: `com.twinforces.grld`
- Team: `G34SYM3XGA`

## Requirements

- macOS 13+
- Apple Silicon (arm64)
- Xcode 16+ (store archive) or Xcode Command Line Tools (local debug)

## App Store archive

```bash
cd macos
xcodebuild -project GRLD.xcodeproj -scheme GRLD \
  -configuration Release archive \
  -archivePath dist/GRLD.xcarchive

xcodebuild -exportArchive -archivePath dist/GRLD.xcarchive \
  -exportOptionsPlist ExportOptions-MAS.plist \
  -exportPath dist/mas \
  DEVELOPMENT_TEAM=G34SYM3XGA \
  -allowProvisioningUpdates
```

See [docs/APPSTORE.md](../docs/APPSTORE.md) for Connect listing copy, review notes, and certificates.

## Local debug (unsigned)

```bash
cd macos
./build.sh
open "dist/Grok Rate Limit Display.app"
```

`./build.sh --package` still makes a zip/DMG for local testing. **Do not** ship that as the store binary; it is ad-hoc signed and has no sandbox.

## Version

Set in `Info.plist`:

- `CFBundleShortVersionString` → **1.0.6** (user-facing)
- `CFBundleVersion` → **9** (build number)

## Layout

```
macos/
├── GRLD.xcodeproj    App Store archive
├── GRLD.entitlements App Sandbox + network client
├── Sources/          Swift sources (MAS target omits AppUpdater + SupportNag)
├── Resources/        Icons
├── Assets.xcassets   App Icon
├── Info.plist
├── build.sh          Local unsigned debug
└── dist/             Local build output (not committed)
```
