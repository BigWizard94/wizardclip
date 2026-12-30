# WizardClip

A privacy-focused clipboard manager for Android, by Bigwizard Media.

WizardClip keeps a searchable history of your clips, pinned clips, and
reusable snippets — locally, on your device, with no account, no ads,
no tracking, and no analytics.

Current version: **1.1.0** (versionCode 3).

## Download

### Stable release

- Release page: https://github.com/BigWizard94/wizardclip/releases/tag/v1.1.0
- Direct APK download: https://github.com/BigWizard94/wizardclip/releases/download/v1.1.0/WizardClip-1.1.0-debug.apk

### Rolling latest build

The rolling `latest` prerelease is deleted and recreated after every
successful push to `main`, so its date, notes, tag, and assets always
match the newest commit. It is a debug-signed preview, not a stable
release.

- Release page: https://github.com/BigWizard94/wizardclip/releases/tag/latest
- Direct APK download: https://github.com/BigWizard94/wizardclip/releases/download/latest/WizardClip-debug.apk

Install: download the APK, allow install from unknown sources /
sideloading when Android asks, then open the APK to install. Each
release includes a `.sha256` checksum file beside the APK.

**Signing note:** GitHub APKs are currently debug-signed, not
release-signed. The published debug APK is about 17.7 MB; CI also
verifies an R8-minified unsigned release build of about 1.3 MB, but
that unsigned build is not published.

**F-Droid:** submission is in progress. WizardClip is not listed on
F-Droid yet.

## Screenshots

| History | Snippets | Devices | Settings |
| --- | --- | --- | --- |
| ![History](fastlane/metadata/android/en-US/images/phoneScreenshots/1.png) | ![Snippets](fastlane/metadata/android/en-US/images/phoneScreenshots/2.png) | ![Devices](fastlane/metadata/android/en-US/images/phoneScreenshots/3.png) | ![Settings](fastlane/metadata/android/en-US/images/phoneScreenshots/4.png) |

## What's new in 1.1.0

- Android cloud backup is disabled (`allowBackup="false"`), so Auto
  Backup cannot upload the clip database to Google Drive and
  `adb backup` cannot extract it.
- Copying a sensitive clip on Android 13+ flags it sensitive to the
  system, hiding it from the clipboard preview and keyboard clipboard
  history.
- Sensitive-clip expiry no longer polls every second; it only ticks
  while a sensitive clip exists.
- History is bounded to the newest 500 unpinned clips, with dedupe
  when the same text is saved again.
- Release builds are R8-minified with resource shrinking.
- Search is described accurately as instant substring search.

See `CHANGELOG.md` for the full history.

## Features (v1, local-only)

- Clipboard history: add a clip by typing, with **Paste from Clipboard**,
  copy any clip back with one tap, delete clips, and clear history
  (snippets survive).
- Instant substring search and filters: All / Pinned / Snippets.
  History keeps the newest 500 unpinned clips (pinned clips and
  snippets are never pruned); re-saving the same text bumps it to
  the top instead of duplicating it.
- Pin and unpin clips.
- Snippets: reusable templates with a title and text — create, edit,
  delete, and copy with one tap.
- Sensitive-clip handling: OTP codes, password-like strings, and
  Luhn-valid card-like numbers are flagged while you type, masked in
  the list, shown with a countdown, and auto-deleted after 5 minutes
  (expired clips are also removed on launch and while the app is open).
  Copying one back on Android 13+ flags it sensitive to the system.
- Share-intent receiver: share text to WizardClip from another app
  (`ACTION_SEND`, `text/plain`) and it is saved as a clip.
- Settings: pause capture, clear history, and the privacy / limitation notes.
- Devices screen: LAN, self-hosted, and managed sync are honestly marked
  as coming in a later update — v1 has no sync and no simulated sync.
- Purple/teal Material 3 design, light and dark themes, edge-to-edge.

## The honest Android limitation

Since Android 10, an app can only read the clipboard while it is in the
foreground. Since Android 12, Android shows a toast whenever an app
reads the clipboard, and since Android 13 the system may clear the
clipboard after about an hour.

WizardClip works with those limits instead of working around them. It
never reads the clipboard in the background, never polls it, and has
no accessibility service and no foreground service. Capture in v1 is
foreground-only: **Paste from Clipboard** while the app is open,
typing a clip, or sharing text to WizardClip. The app says this
in-app, in Settings and on the History screen.

## Privacy model

- **Local-only in v1.** Clips and snippets live in a Room database on
  this device. Nothing is sent anywhere.
- **Zero Android permissions.** The manifest declares no permissions
  at all — including no network permission. The local-only claim is
  true in the manifest, not just in docs.
- **Cloud backup disabled.** `allowBackup="false"` keeps the clip
  database out of Google Drive Auto Backup and `adb backup`.
- **No third-party SDKs** beyond AndroidX / Room / Compose / Material 3.
  No analytics or crash-reporting SDKs.
- **No account, no login.**
- Sensitive clips are masked, auto-deleted after 5 minutes, and
  flagged sensitive when copied back on Android 13+.

See `PRIVACY.md` for the full privacy policy.

Sync roadmap (not in v1): local-first, zero-knowledge end-to-end
encryption (the server only ever sees ciphertext), LAN / peer-to-peer
and self-hosted relay free forever, and an optional paid managed relay
later. Privacy and encryption will be identical across all three —
paying would only ever pay for hosting, never for privacy.

## Building

Requirements: JDK 17, Android SDK with platform `android-36` and
build-tools `36.0.0`.

```sh
./gradlew assembleDebug
```

The debug APK is at:

```
app/build/outputs/apk/debug/app-debug.apk
```

Run the unit tests (sensitive-clip detector):

```sh
./gradlew testDebugUnitTest
```

GitHub Actions runs the unit tests, builds the debug APK, and verifies
the R8-minified unsigned release build on every push to `main`. After
a green push to `main`, it deletes and recreates the rolling `latest`
prerelease with fresh notes and assets. Pushing a version tag (`v*`)
runs the stable-release workflow, which publishes a stable GitHub
Release with notes generated from `CHANGELOG.md`. Debug signing only —
there is no release keystore in this repository.

## Project

- Package: `info.bigwizardmedia.wizardclip`
- Language: Kotlin + Jetpack Compose + Material 3, Room 3
- `compileSdk` / `targetSdk`: 36, `minSdk`: 26
- License: MIT (see `LICENSE`)

WizardClip is a working name and may change.
