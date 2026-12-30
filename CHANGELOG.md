# Changelog

## Unreleased

- Fix: the Settings footer now shows the real app version
  (`BuildConfig.VERSION_NAME`) instead of a hardcoded "1.0.1".
- Docs: added real device screenshots (History, Snippets, Devices,
  Settings) to the README and the F-Droid fastlane metadata.

## 1.1.0

- Privacy: Android cloud backup is now disabled, so Auto Backup can
  no longer upload the clip database to Google Drive.
- Privacy: copying a sensitive clip on Android 13+ flags it sensitive
  to the system, hiding it from the clipboard preview and keyboard
  clipboard history.
- History is bounded to the newest 500 unpinned clips (pinned clips
  and snippets are never pruned), and re-saving the same text bumps
  it to the top instead of creating duplicates.
- Sensitive-clip expiry no longer polls every second; it only ticks
  while a sensitive clip exists.
- Release builds are now R8-minified with resource shrinking.
- Docs: search is described accurately as instant substring search.

## 1.0.1

- Fixed the History composer button layout: "Paste from Clipboard",
  "Save clip", and "Save as snippet" now wrap onto a second line on
  narrow phones (FlowRow) instead of squeezing "Save as snippet" into
  a narrow vertical column. Labels, order, icons, and enabled logic
  are unchanged.

## 1.0.0

- Initial local-only release.
- Clipboard history: add a clip by typing, Paste from Clipboard, copy
  any clip back with one tap, delete clips, and clear history
  (snippets survive).
- Instant substring search and filters: All / Pinned / Snippets. Pin and
  unpin clips.
- Snippets: reusable templates with a title and text — create, edit,
  delete, and copy with one tap.
- Sensitive-clip handling: OTP codes, password-like strings, and
  Luhn-valid card-like numbers are flagged while typing, masked in
  the list, shown with a countdown, and auto-deleted after 5 minutes.
- Share-intent receiver: share text to WizardClip from another app
  (`ACTION_SEND`, `text/plain`).
- Settings: pause capture, clear history, and the privacy /
  limitation notes. Devices screen explains that sync is coming in a
  later update.
- No account, no ads, no tracking, no analytics, no network
  permission. See `PRIVACY.md`.
