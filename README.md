# ProductLens

ProductLens is a cross-platform Flutter app for scanning products, reviewing verified details, and comparing options before you buy.

This repository currently includes **Phase 1 — Project Foundation & Branding**.

## Identity

- App name: `ProductLens`
- Application ID / Android package: `com.sentencia.sql.lens`
- Flutter SDK: `>=3.8.0 <4.0.0`
- Android `compileSdk` / `targetSdk`: `37`
- Android `minSdk`: `24` (Flutter 3.50 default, compatible with the Phase 1 plugins)

## Run the app

```bash
flutter pub get
flutter gen-l10n
flutter run
```

To build an Android debug APK:

```bash
flutter build apk --debug
```

Regenerate launcher icons and native splash after branding changes:

```bash
dart run flutter_launcher_icons
dart run flutter_native_splash:create
```

## Phase 1 scope

Included now:

- Feature-first architecture
- Material 3 light and dark themes
- English and Spanish localization
- GoRouter + bottom navigation (Home, Explore, Favorites, Profile)
- Scan entry accessible from Home and Explore
- Branding, launcher icons, and splash screens
- Reusable UI components

Not included yet (later phases):

- Live camera barcode scanning
- Open Food Facts / Open Beauty Facts / related APIs
- Product details, comparison, favorites persistence, and history

Do not continue to Phase 2 until this foundation is approved.
