# Hanna Bakery POS (Flutter) — Hanna Solutions

Bakery ka executive POS: Android + iPad/iOS + Windows. Hanna Software Series ki **alag app**:
Android / iOS `com.hannasolutions.bakery`, Windows data `%APPDATA%\Hanna Solutions\Hanna Bakery POS`,
installer `HannaBakeryPOS-Setup-<version>.exe` (apna AppId). Series ki baqi apps ke saath ek hi phone / PC par chal sakti hai.

## Bakery modules
- **Cake / custom orders:** advance, delivery date + waqt, pickup / home delivery, baqi wusooli, cancel (advance wapsi =
  expense), slip print, WhatsApp par slip aur "order tayyar hai" paigham, aaj / kal ki notification.
- **Production & recipes:** batch se kacha maal minus, tayyar maal plus (Stock History mein), kache maal ki laagat se
  tayyar item ki **cost khud update** (weighted average) taake munafa sahi aaye.
- **Wastage:** baasi / kharab / jala / bacha maal — stock kam, aaj / 7 din / mahine ka nuqsan (cost par).
- Sale (weight se bhi), purchase, stock, parties (khata), expenses, workers, day book, reports, backup, cloud sync, printer.

Tafseel: `docs/BAKERY_GUIDE.md`. License (offline, device-bound, Ed25519 + 7 din trial): `docs/LICENSE_GUIDE.md`.

## Design — "Cocoa & Mulberry" (HD premium)
- Gehre cocoa / plum surfaces + mulberry accent (light `#A12D6C`, dark `#F08CC0`), dark mode default.
  Error / "dena hai" ka laal orange-red rakha hai taake accent se na mile.
- Rang ek jagah: `lib/theme/theme_manager.dart` (`AppPalette` light/dark, `heroTop/heroBottom`, `gold` = gehre surfaces
  ka berry-rose accent, `onAccent`). Component theme: `lib/theme/app_theme.dart`.
- Premium parts: `lib/widgets/bakery_premium.dart` (hero, pills, KPI tiles), `premium_header.dart`, logo `hanna_bakery_logo.dart`.
- Dashboard: hero (aaj ki sale, aaj ke orders, order baqi, quick pills + search), Today's Bake Board, performance KPIs,
  Bakery Control grid. PC par alag wide layout.
- App icon (HD, series ka andaaz: mulberry + gold ring + gold H + cake): `app_icon/` (SVG master + Android / iOS PNG) aur `windows_assets/app_icon.ico`.

## Folder structure
- `lib/` — app (screens, db, sync, backup, services, models, utils, widgets, theme, license, desktop)
- `test/` — Dart tests (`flutter test`)
- `firebase/` — Firestore rules / indexes (cloud sync) + `rules-tests/`
- `tools/` — `android_fix.sh` (CI: Android native hissa, signing), `license/` (license key generator), `import_zip.sh`,
  `check_root.sh`, `make_legacy_fixtures.py`, privacy / rules deploy scripts
- `docs/` — bakery guide, license, setup, cloud sync, device roles, backup, expiry, app rules
- `web_public/` — privacy policy page
- `.github/workflows/` — `build.yml` (analyze + test, Android APK/AAB, iOS, Windows exe), `import-zip.yml`, `firebase-rules-test.yml`

`android/`, `ios/`, `windows/` repo mein nahi; CI `flutter create` se banata hai.

## Build (GitHub Actions)
- **Build** workflow: Actions › Build › Run workflow (aur `main` par push). Pehle Analyze + Test, phir Android / iOS / Windows.
- Flutter version `build.yml` ke `FLUTTER_VERSION` mein (abhi 3.47.x).
- Android secrets: `KEYSTORE_BASE64`, `KEYSTORE_PASSWORD`, `KEY_PASSWORD` (alias `ahkey`) — inhi se update hoti rehti hai.
- `pubspec.lock` repo mein hai; CI lock check karta hai.

## Windows (PC)
- Artifact: `HannaBakeryPOS-Setup-<version>.exe` (installer) aur `Hanna-Bakery-POS-windows.zip` (portable).
- VC++ runtime bundle, Windows 10/11 64-bit, admin ki zaroorat nahi, ek waqt mein ek hi app (DB mehfooz).
- Data `%APPDATA%\Hanna Solutions\Hanna Bakery POS` — uninstall / update par nahi mitta; naam **kabhi na badlein**.
- PC par: sidebar menu, text size (Ctrl + / −), shortcuts (F1). Bluetooth printer / notifications / background sync nahi.

## Code zip se update
Zip mein ek wrapper folder; repo root par `.zip` daalein to `import-zip.yml` unzip karke files add / overwrite karta hai
(`.github/` ko haath nahi lagata). Phir Build chalayein.

## Checks
`flutter analyze && flutter test`, aur `bash tools/check_root.sh`.
