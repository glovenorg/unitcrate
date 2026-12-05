# UnitCrate

UnitCrate is a fast, fully offline unit converter for Android. It converts length,
mass, temperature, volume, area, speed, time and digital data, and it asks for **no
Android permissions** and collects **no personal data**.

- Package ID: `com.ahmedmaache.unitcrate`
- Privacy policy: <https://glovenorg.github.io/unitcrate/privacy-policy.html>
- Play data-safety notes: [`docs/data-safety.md`](docs/data-safety.md)
- Store listing copy: [`store-assets/store-listing.md`](store-assets/store-listing.md)
- Play Console submission steps: [`store-assets/PLAY-CONSOLE-CHECKLIST.md`](store-assets/PLAY-CONSOLE-CHECKLIST.md)

## Features

- Eight categories and 65 units, with precise conversion factors
- Instant results while typing, one-tap unit swap, copy to clipboard
- A quick reference table for every unit in the selected category
- Material 3 light and dark themes
- Works without a network connection
- No accounts, ads, analytics, trackers or third-party SDKs

Every conversion runs on the device. The release manifest declares no permissions.

## Privacy

UnitCrate does not collect, transmit, sell or share any information. There is no
sign-in and no server component. Uninstalling the app removes everything, because
nothing is stored off the device. The full policy is published at the URL above and
its source is in [`docs/privacy-policy.html`](docs/privacy-policy.html).

## Build

Requirements: Flutter 3.50+ (Dart 3.13+), JDK 17 and Android SDK 36.

```bash
flutter pub get
flutter analyze
flutter test
flutter build appbundle --release
```

The release build is signed from `android/key.properties` and the upload keystore.
**Those files are not in this repository.** To build your own signed bundle, create
a keystore and `android/key.properties` as described in the
[Flutter deployment guide](https://docs.flutter.dev/deployment/android#sign-the-app),
or reuse the Play-ready toolchain at
<https://github.com/ahmedmaache/play-ready-flutter>.

Release output: `build/app/outputs/bundle/release/app-release.aab`.

## Tests and screenshots

`flutter test` runs the conversion, formatting, parsing and widget tests.

The three Play Store screenshots in `store-assets/screenshots/` are genuine renders
of the shipped UI at 1080x1920, not mockups. They are produced from the widget tree
with real Roboto and Material Icons fonts:

```bash
flutter test --update-goldens --run-skipped -t screenshots
```

Goldens are written to `test/goldens/`. Copy them to `store-assets/screenshots/` in
the order `phone-01`, `phone-02`, `phone-03` after any UI change, then re-check them
at full size before uploading.

## Project layout

| Path | Contents |
| --- | --- |
| `lib/units.dart` | Unit definitions, conversion maths, parsing and formatting |
| `lib/main.dart` | App shell, theme and category home screen |
| `lib/converter_page.dart` | Converter screen and quick reference table |
| `lib/about_page.dart` | About, tappable privacy policy, support and source links |
| `test/units_test.dart` | Conversion, formatting and parsing tests |
| `test/widget_test.dart` | Home, conversion and swap widget tests |
| `test/screenshots_test.dart` | Store screenshot generator (tagged `screenshots`) |
| `docs/` | GitHub Pages site with the privacy policy |
| `store-assets/` | Icon, feature graphic, screenshots and listing copy |

## Contact

AHMED MAACHE - <https://github.com/glovenorg/unitcrate/issues>
