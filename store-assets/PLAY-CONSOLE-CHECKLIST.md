# UnitCrate — Play Console submission checklist

This file covers the account-level steps that cannot be automated from the
repository. The build itself is already Play-ready: signed AAB, `targetSdk 36`,
64-bit native libraries, no debug flag, no permissions, no ads, no analytics.

## 0. Before you start

- [ ] Play Console developer account is active and identity verification is complete.
- [ ] 2-Step Verification is enabled on the Google account that owns Play Console.
- [ ] You have the upload keystore and `android/key.properties` backed up somewhere
      safe (password manager + offline copy). Losing the upload key is recoverable
      through Play App Signing, but it delays updates.
- [ ] The privacy policy is live:
      <https://glovenorg.github.io/unitcrate/privacy-policy.html>

## 1. Create the app

- [ ] **All apps → Create app**
- [ ] App name: `UnitCrate`
- [ ] Default language: `English (United States)`
- [ ] App or game: `App`
- [ ] Free or paid: `Free`
- [ ] Accept the developer program policies and US export declarations.

## 2. Upload the release

- [ ] **Testing → Closed testing** (or **Production → Create new release** once
      testing access is granted).
- [ ] Upload `dist/com.ahmedmaache.unitcrate-1.0.0+1.aab`.
- [ ] Let Play App Signing handle the app signing key (recommended). The uploaded
      AAB is signed with the local upload key.
- [ ] Release name: `1.0.0 (1)`.
- [ ] Release notes: `First release. Offline unit converter with no ads, no tracking
      and no permissions.`

## 3. Store listing

Copy the text from `store-assets/store-listing.md`.

- [ ] App name, short description, full description.
- [ ] App icon: `store-assets/icon-512.png` (512 × 512).
- [ ] Feature graphic: `store-assets/feature-graphic-1024x500.png` (1024 × 500).
- [ ] Phone screenshots: `store-assets/screenshots/phone-01..03-1080x1920.png`
      (real 1080 × 1920 renders of the shipped UI; 3 screenshots, Play needs 2+).
- [ ] Category: `Tools` (or `Utilities`).
- [ ] Contact email: `365042027+glovenorg@users.noreply.github.com`
      (or replace with a monitored mailbox before submitting; the policy must match).
- [ ] Website (optional): <https://glovenorg.github.io/unitcrate/>
- [ ] Privacy policy URL:
      <https://glovenorg.github.io/unitcrate/privacy-policy.html>

## 4. App content declarations

- [ ] **Privacy policy**: paste the URL above.
- [ ] **Ads**: `No, my app does not contain ads`.
- [ ] **App access**: `All functionality is available without special access`
      (no login, no restricted content).
- [ ] **Content rating**: complete the questionnaire. UnitCrate is a reference
      utility with no violence, sex, profanity, drugs, gambling, or user-generated
      content. Expect an `Everyone` / `3+`-style rating.
- [ ] **Target audience**: select the age groups you intend (for a general utility,
      `13+` is the simplest defensible choice). Do not target children.
- [ ] **News app**: `No`.
- [ ] **Data safety**:
  - [ ] Does your app collect or share any required user data types? `No`.
  - [ ] No data is collected, shared, or processed off the device.
  - [ ] No data deletion request is needed because no data is stored off-device.
  - [ ] Confirm the summary matches `docs/data-safety.md`.
- [ ] **Government app**: `No`.
- [ ] **Financial features**: `None`.
- [ ] **Health**: `No`.
- [ ] **Permissions**: UnitCrate declares no runtime permissions; nothing to declare.

## 5. Testing and rollout

- [ ] If this is a **new personal developer account** created after 13 Nov 2023,
      Play requires **closed testing with at least 12 testers for 14 continuous
      days** before you can apply for production access. Recruit testers, add their
      Google accounts to the tester list, and keep them opted in for the full period.
- [ ] Fix any pre-launch report issues (crashes, accessibility, layout).
- [ ] Apply for production access and complete the short questionnaire.
- [ ] Create the production release with the same AAB (or a higher versionCode).
- [ ] Roll out to 100%.

## 6. After launch

- [ ] Keep the privacy policy URL stable; if the repo or Pages setup changes,
      update the Play listing *and* the in-app About screen together.
- [ ] For every update, increment `versionCode` (the `+N` in `pubspec.yaml` or
      `-BuildNumber` in the build script) and rebuild/verify the AAB.
- [ ] Re-run `scripts/70-verify-aab.ps1` before every upload.

## Honest caveat

These steps satisfy Google's published technical and policy requirements as of the
build date. Google makes the final decision on every submission; no repository can
guarantee approval. The most common remaining causes of rejection are account-level
(identity, testing requirements, declarations) rather than the APK/AAB itself.
