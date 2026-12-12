# Hanna Footwear (Flutter) — Hanna Solutions

Shoe store (joota dukaan / "shoe point") ka executive POS: Android + iPad/iOS + Windows. Hanna Software Series ki **alag app**:
Android / iOS `com.hannasolutions.shoes`, Windows data `%APPDATA%\Hanna Solutions\Hanna Footwear`,
installer `HannaFootwear-Setup-<version>.exe` (apna AppId). Series ki baqi apps ke saath ek hi phone / PC par chal sakti hai.
Base: Hanna Bakery POS (bakery ke orders / production / wastage hata kar shoe modules).

## Shoe modules
- **Shoe Articles:** ek form mein article (maslan "Bata 821"), brand, Gents / Ladies / Kids, qism, colors, size run
  (6–11, 39–44 … ek tap) aur har color x size ka opening stock. Har khana alag item banta hai (apna barcode `S…`),
  is liye Sale, Purchase, Return, Stock, cloud Sync aur Backup sab pehle jaise chalte hain.
- **Size x color chart:** article kholte hi har size / color ke pairs (laal = khatam, peela = kam); khana dabayein to
  barcode, sticker, item edit. Saare sizes ka rate ek saath; baad mein naye size / color.
- **Size Stock Report:** kaunse article ke kaunse size mangwane hain, aur har size ke kul pairs (Gents / Ladies / Kids).
- **Barcode stickers:** 50x25 / 38x25 roll ya A4 sheet; article ke saare stock ke sticker ek tap mein.
- **Size Exchange (Admin):** bill › wapas aane wala joota › naya size; farq (lena / dena) screen batati hai.
- **Best sellers:** pichhle 30 din ke sab se zyada bikne wale articles / sizes (Size Stock Report).
- **Roz subah notification:** "X size khatam" — tap par Size Stock Report.
- Dashboard: aaj ki sale, stock mein pairs, khatam sizes; "Sizes to order" board; Shoe Store Control grid.
- Baqi wahi: sale / return, purchase, parties (khata), expenses, workers, day book,
  reports, backup, cloud sync, printer, license.

Article ki maloomat har item ke `searchTag` mein `shoe|article|color|size|gender|brand` ki shakal mein hai (cloud sync aur
backup mein pehle se jata hai — nayi table / migration nahi). Item edit screen par ye tag band (read-only) hai.
User guide: `docs/SHOES_GUIDE.md`. Code: `lib/models/shoe.dart`, `lib/db/shoe_repository.dart`, `lib/screens/shoe_*.dart`, tests `test/shoe_test.dart`, `test/shoe_repository_test.dart`.

License (offline, device-bound, Ed25519 + 7 din trial): `docs/LICENSE_GUIDE.md`. Is app ki **apni** key hai (prefix `HSH1`),
Bakery wali key / license yahan nahi chalta. Private key `hanna_shoe_license_private.key` repo mein kabhi na daalein.

## Design — "Royal Blue & Gold" (HD premium)
- Gehre navy surfaces + royal blue accent (light `#2563C9`, dark `#6FA8FF`) aur gold, dark mode default.
- Rang ek jagah: `lib/theme/theme_manager.dart` (`AppPalette` light/dark, `heroTop/heroBottom`, `gold` = gehre surfaces
  ka gold accent, `onAccent`). Component theme: `lib/theme/app_theme.dart`.
- Premium parts: `lib/widgets/shoe_premium.dart` (hero, pills, KPI tiles), `premium_header.dart`, logo + `ShoeMark`
  `hanna_shoe_logo.dart`.
- App icon (HD, series ka andaaz: royal blue + gold ring + gold H + cream juta): `app_icon/` (SVG master + Android / iOS PNG)
  aur `windows_assets/app_icon.ico`.

## Folder structure
- `lib/` — app (screens, db, sync, backup, services, models, utils, widgets, theme, license, desktop)
- `test/` — Dart tests (`flutter test`)
- `firebase/` — Firestore rules / indexes (cloud sync) + `rules-tests/`
- `tools/` — `android_fix.sh` (CI: Android native hissa, signing), `license/` (license key generator), `import_zip.sh`,
  `check_root.sh`, `make_legacy_fixtures.py`, privacy / rules deploy scripts
- `docs/` — license, setup, cloud sync, device roles, backup, expiry, app rules
- `web_public/` — privacy policy page
- `.github/workflows/` — `build.yml` (analyze + test, Android APK/AAB, Windows exe; iOS band), `import-zip.yml`, `firebase-rules-test.yml`

`android/`, `ios/`, `windows/` repo mein nahi; CI `flutter create` se banata hai.

## Build (GitHub Actions)
- **Build** workflow: Actions › Build › Run workflow (aur `main` par push). Pehle Analyze + Test, phir Android / iOS / Windows.
- Flutter version `build.yml` ke `FLUTTER_VERSION` mein (abhi 3.47.x).
- Android secrets: `KEYSTORE_BASE64`, `KEYSTORE_PASSWORD`, `KEY_PASSWORD` (alias `ahkey`) — inhi se update hoti rehti hai.
- `pubspec.lock` repo mein hai; CI lock check karta hai.

## Windows (PC)
- Artifact: `HannaFootwear-Setup-<version>.exe` (installer) aur `Hanna-Shoe-POS-windows.zip` (portable).
- VC++ runtime bundle, Windows 10/11 64-bit, admin ki zaroorat nahi, ek waqt mein ek hi app (DB mehfooz).
- Data `%APPDATA%\Hanna Solutions\Hanna Footwear` — uninstall / update par nahi mitta; naam **kabhi na badlein**.
- PC par: sidebar menu, text size (Ctrl + / −), shortcuts (F1). Bluetooth printer / notifications / background sync nahi.

## Code zip se update
Zip mein ek wrapper folder; repo root par `.zip` daalein to `import-zip.yml` unzip karke files add / overwrite karta hai
(`.github/` ko haath nahi lagata). Phir Build chalayein.

## Checks
`flutter analyze && flutter test`, aur `bash tools/check_root.sh`.
