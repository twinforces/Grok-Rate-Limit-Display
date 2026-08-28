# Mac App Store listing — Grok Rate Limit Display

Publisher: Pierce Wetter (Twinforces / GrumpyTechBro), team `G34SYM3XGA`.  
Original app: [@blankspeaker](https://github.com/blankspeaker/Grok-Rate-Limit-Display) (MIT).

## Identity

| Field | Value |
|---|---|
| Name | Grok Rate Limit Display |
| Subtitle | Weekly SuperGrok usage in the menu bar |
| Bundle ID | `com.twinforces.grld` |
| SKU | `grld-macos` |
| Version | 1.0.6 (build 9) |
| Category | Utilities |
| Price | Free |
| Age | 4+ |
| Platforms | macOS 13+, Apple Silicon |
| Privacy policy | https://www.grumpytechbro.com/privacy.html |
| Support URL | https://github.com/twinforces/Grok-Rate-Limit-Display |
| Marketing URL | https://github.com/blankspeaker/Grok-Rate-Limit-Display |

## Description (App Store)

Grok Rate Limit Display shows your weekly SuperGrok usage in the macOS menu bar: used and remaining percent, category breakdown, and a daily chart.

This is an unofficial third-party app. It is not affiliated with, supported, or endorsed by SpaceXAI, X, or Grok.

Based on the open-source Grok Rate Limit Display by @blankspeaker (MIT License). This Mac App Store edition is signed and published by Pierce Wetter.

A SuperGrok or SuperGrok Heavy plan is required. Sign in with your SpaceXAI / Grok account in your browser. Tokens stay on your Mac.

Updates come from the App Store.

## Keywords

Grok, SuperGrok, rate limit, usage, menu bar, quota, xAI

## What’s New (1.0.6)

First Mac App Store release. Sandboxed, signed with the publisher’s Apple Developer ID, and credited to the original author @blankspeaker.

## Review notes

This is a **menu bar accessory** (`LSUIElement`). After install, look in the menu bar for a gauge icon — there is no Dock icon.

**Sign-in:** Settings → Sign In to Grok…. The app opens the system browser with an OAuth device code (RFC 8628). Complete sign-in at auth.x.ai, then return to the app. There is no in-app WebView.

**Account:** A SuperGrok or SuperGrok Heavy subscription is required for weekly usage. A free Grok plan shows an in-app message that SuperGrok is required.

If you cannot complete SuperGrok sign-in, please watch the attached screen recording of the signed-in menu and daily chart.

The app talks only to SpaceXAI / Grok HTTPS APIs (`auth.x.ai`, `cli-chat-proxy.grok.com`) and URLs the user opens. The publisher does not operate a backend and does not receive tokens.

## Privacy nutrition

- Data not collected by the publisher
- Not used for tracking
- Sign-in tokens and usage history stay in the app sandbox on device
- Account identifiers are sent only to xAI APIs the user signs into

The listing privacy policy is https://www.grumpytechbro.com/privacy.html (publisher collects nothing). This app uses the user’s existing SpaceXAI account; the publisher does not create an account.

## Certificates

Need (team G34SYM3XGA):

1. Apple Distribution (Mac App Store) — existing identities are **expired**
2. Mac Installer Distribution
3. App ID `com.twinforces.grld`
4. Mac App Store provisioning profile

Create in Xcode → Settings → Accounts → Manage Certificates, or developer.apple.com.

**Current blocker (2026-08-28):** a Release archive of this project succeeds, but MAS export fails until those two items exist:

- `error: exportArchive No signing certificate "Mac Installer Distribution" found`
- `error: exportArchive No profiles for 'com.twinforces.grld' were found`

After you create them (Xcode can mint the installer cert and Mac App Store profile once you are signed into team G34SYM3XGA), re-run the export command below. The local Debug/Release archive currently signs with **Apple Development**; export re-signs with **Apple Distribution**.

## Archive

```bash
cd macos
xcodebuild -project GRLD.xcodeproj -scheme GRLD \
  -configuration Release -destination "generic/platform=macOS" \
  archive -archivePath dist/GRLD.xcarchive \
  DEVELOPMENT_TEAM=G34SYM3XGA

xcodebuild -exportArchive -archivePath dist/GRLD.xcarchive \
  -exportOptionsPlist ExportOptions-MAS.plist \
  -exportPath dist/mas
```

Then upload the exported `.pkg` with Transporter or Organizer → Distribute App.

## Screenshots

Mac App Store sizes: 1280×800, 1440×900, 2560×1600, or 2880×1800. Capture:

1. Menu bar popup with weekly usage and chart
2. Sign-in window
3. First-run disclaimer (credits the original author)

`docs/screenshots/macos-*.png` are too small to upload as-is.
