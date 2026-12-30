# Release checklist

Status of v1.1.0 (Dec 29, 2026 audit-fix pass): privacy holes closed
(cloud backup disabled, sensitive-copy flag), expiry scheduling,
history cap/dedupe, R8-minified release build, version bump
(versionCode 3 / versionName 1.1.0), `CHANGELOG.md`, `PRIVACY.md`,
fastlane store metadata (title, descriptions, changelog, icon), the
`v1.1.0` tag, and a stable GitHub Release for v1.1.0 are done.

## Release process (how every release works from now on)

Chase's rule: notes stay nice and orderly, and every release gets
fresh notes — never a stale date or leftover text from an older build.

### Rolling `latest` prerelease (automatic, every push to `main`)

`.github/workflows/build.yml` runs unit tests, builds the debug APK,
and verifies the R8-minified unsigned release build. Only after all
of that succeeds on a push to `main` does it publish — by **deleting
the old `latest` release and its tag, then recreating both** at the
new commit with fresh notes (version, commit, build date, SHA-256),
fresh assets (`WizardClip-debug.apk` + `.sha256`), and a current
release date. It is always a prerelease and always debug-signed —
never presented as a stable release. Uses only the built-in
`GITHUB_TOKEN`.

### Stable release (every new version)

1. Bump `versionName` / `versionCode` in `app/build.gradle.kts`.
2. Add a `## X.Y.Z` section to `CHANGELOG.md` describing the release.
3. Update `README.md` / `PRIVACY.md` facts if anything changed.
4. Commit, push to `main`, and confirm CI is green.
5. Device-test the rolling `latest` APK on a real phone.
6. Tag the release commit `vX.Y.Z` and push the tag.
7. `.github/workflows/release.yml` then automatically:
   - verifies the tag matches `versionName`,
   - runs unit tests and builds debug + unsigned release (R8 check),
   - generates orderly release notes from the `CHANGELOG.md` section
     (what's new, privacy facts, install steps, signing note,
     SHA-256, build table, source links),
   - creates the stable (non-prerelease) GitHub Release marked as
     latest, with `WizardClip-X.Y.Z-debug.apk` + `.sha256` attached.
8. If a stable release ever needs its assets/notes regenerated for an
   existing tag, run the "Publish stable release" workflow manually
   (workflow_dispatch) with that tag — it rebuilds from the tag and
   updates the release in place.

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
      secrets and sign the stable-release APK only after the keystore
      exists and is backed up. Until then, GitHub APKs are honestly
      labeled debug-signed.
- [ ] F-Droid submission (in progress, not listed yet): fastlane text
      metadata + icon are in the repo and the `v1.1.0` tag exists.
      Still needed: real phone screenshots (below), then a merge
      request to gitlab.com/fdroid/fdroiddata adding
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
  release. Stable releases are versioned `v*` tags with their own
  fresh notes, published by the stable-release workflow.
- Do not edit the rolling `latest` release in place to "update" it —
  CI deletes and recreates it so the date and notes stay fresh.
