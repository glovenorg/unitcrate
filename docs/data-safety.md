# Google Play Data safety map - UnitCrate

The app declares **no data collection** in `app.config.json`.

In Play Console -> App content -> Data safety answer:

- Does your app collect or share any of the required user data types? **No**
- Is all user data collected by your app encrypted in transit? **N/A** (nothing collected)
- Do you provide a way for users to request that their data is deleted? **N/A** (no data collected)

Only choose this if the shipped build truly contains no analytics, ads, crash reporting, accounts,
purchases, or third-party SDKs that collect data. A plain Flutter app matches this. Adding Firebase,
Crashlytics, AdMob, Sentry, or similar means you must flip the matching flag and re-generate.
