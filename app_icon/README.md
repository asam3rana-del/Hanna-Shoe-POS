# Hanna Bakery POS — app icon

Hanna Software Series ka Bakery icon (HD, series ka andaaz): mulberry radial background (`#8E2C60 → #2E0A1E`),
patli gold ring, gold "H" ke sutoon (metallic gradient, halka saya), beech mein cream 2 manzila cake (mulberry
frosting, gold lau). Har series app: apna rang + gold ring + gold H + beech mein product ka nishaan.
Android adaptive foreground mein ring + H 74% par (gol launcher par na kate).

- `hanna_bakery_icon.svg` — poora icon (master). `hanna_bakery_foreground.svg` — bina background (Android adaptive).
- `android/` — CI (`build.yml` › Set Android app icon) `android/app/src/main/res/` mein copy karta hai; adaptive background `#561539`.
- `ios/icon_<px>.png` — CI AppIcon.appiconset ki har PNG ko usi size se badalta hai (alpha nahi, background `#561539`).
- Windows: `../windows_assets/app_icon.ico` (16–256 px).
- App ke andar (About / License / Settings) wahi logo `lib/widgets/hanna_bakery_logo.dart` mein CustomPaint se.

Icon badalna ho to SVG badal kar ye PNG/ICO dobara banayein (rsvg-convert + ImageMagick).
