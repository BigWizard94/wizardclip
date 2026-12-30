# Release checklist

Status of v1.1.0 (Dec 29, 2026 audit-fix pass): privacy holes closed
(cloud backup disabled, sensitive-copy flag), expiry scheduling,
history cap/dedupe, R8-minified release build, version bump
(versionCode 3 / versionName 1.1.0), `CHANGELOG.md`, `PRIVACY.md`,
and fastlane store metadata (title, descriptions, changelog, icon)
are done. Rolling auto-publish is implemented in
`.github/workflows/build.yml`: after every successful push to `main`,
CI runs unit tests, builds debug + unsigned release (R8 check)
APKs, and updates one rolling `latest` prerelease (debug-signed
preview, never a stable release) with `WizardClip-debug.apk` and its
`.sha256` file, using only the built-in `GITHUB_TOKEN`.

## Remaining decisions / Chase-only items

- [ ] Release keystore: create a release signing keystore, store it
      outside the repository, and back it up externally (password
      manager / encrypted USB). Losing it breaks the update path for
      existing installs. No keystore was created in this change, and
      no password is recorded anywhere in this repository.
      Suggested commands (run locally, choose your own passwords —
      never share them in chat or commit them):

      ```sh
      keytool -genkeypair -v \
        -keystore wizardclip-release.jks \
        -alias wizardclip \
        -keyalg RSA -keysize 4096 -validity 10000
      # Verify:
      keytool -list -v -keystore wizardclip-release.jks -alias wizardclip
      ```

      F-Droid signs its own build from source, so the keystore is
      for GitHub/Play builds — but create it before F-Droid
      inclusion if reproducible builds (same signature everywhere)
      are ever wanted; switching later is painful.
- [ ] Release signing in CI: add the keystore to GitHub Actions
      secrets and a release build workflow only after the keystore
      exists and is backed up.
- [ ] F-Droid submission: fastlane text metadata + icon are in the
      repo. Still needed: real phone screenshots (below), a `v1.1.0`
      tag on the release commit, then a merge request to
      gitlab.com/fdroid/fdroiddata adding
      `metadata/info.bigwizardmedia.wizardclip.yml`. Verify F-Droid's
      builders support compileSdk 36 / AGP 9.1.1 / Gradle 9.3.1
      during submission. Google Play ($25 developer fee) remains a
      separate later decision.
- [ ] Screenshots for store listings: real phone screenshots of
      History, Snippets, and Settings with example data (no real
      clips), saved to
      `fastlane/metadata/android/en-US/images/phoneScreenshots/`
      as `1.png`, `2.png`, ... Do not use marketing slides.
- [ ] Device test of v1.1.0 on a real phone: paste/copy, search/pin,
      snippet edit, Share-to-WizardClip, sensitive-clip countdown /
      expiry, sensitive copy not appearing in keyboard clipboard
      history, pause toggle, dark theme.
- [ ] Sync Phase 2 scope (separate work, not part of v1.1.0):
      LAN / peer-to-peer first, or self-hosted relay first, and the
      E2E encryption design. No sync code is in v1.1.0.

## Do not do for a v1 release

- Do not add an INTERNET or other network permission to the v1
  local-only build.
- Do not present the rolling `latest` debug prerelease as a stable
  release. Versioned stable releases (`v*` tags) come only after
  device testing above.
