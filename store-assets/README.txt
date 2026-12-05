GOOGLE PLAY GRAPHICS - UPLOAD MAP
================================
icon-512.png                   -> Store listing > App icon
feature-graphic-1024x500.png   -> Store listing > Feature graphic
screenshots/phone-*.png        -> Store listing > Phone screenshots (2-8)

Rules enforced by this generator:
- Icon: 512x512, 32-bit PNG
- Feature graphic: 1024x500, no critical content at the edges
- Screenshots: 1080x1920 (9:16), well above the 320px minimum

IMPORTANT: screenshots/phone-*.png are real renders of the shipped UI at
1080x1920, produced from the widget tree by test/screenshots_test.dart with
real fonts. They are not mockups. Regenerate them after UI changes with:
  flutter test --update-goldens --run-skipped -t screenshots
then copy test/goldens/{home,converter,privacy}-1080x1920.png over
screenshots/phone-0{1,2,3}-1080x1920.png. Do not use device frames that
misrepresent the app, competitor marks, or screenshots that do not match
the shipped UI.
