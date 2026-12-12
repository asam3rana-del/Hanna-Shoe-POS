# Hanna Footwear — app icon

Hanna Software Series ka Shoes icon (HD, series ka andaaz): royal blue radial background (`#2F6FD0 → #071A3D`),
patli gold ring, gold "H" ke sutoon (metallic gradient, halka saya), beech mein cream juta (gehra neela sole, neeli silai
aur fete). Har series app: apna rang + gold ring + gold H + beech mein product ka nishaan.
Android adaptive foreground mein ring + H 74% par (gol launcher par na kate).

- `hanna_shoe_icon.svg` — poora icon (master). `hanna_shoe_foreground.svg` — bina background (Android adaptive).
- `android/` — CI (`build.yml` › Set Android app icon) `android/app/src/main/res/` mein copy karta hai; adaptive background `#153E86`.
- `ios/icon_<px>.png` — CI AppIcon.appiconset ki har PNG ko usi size se badalta hai (alpha nahi, background `#153E86`).
- Windows: `../windows_assets/app_icon.ico` (16–256 px).
- App ke andar (About / License / Settings) wahi logo `lib/widgets/hanna_shoe_logo.dart` mein CustomPaint se.

Icon badalna ho to SVG badal kar ye PNG/ICO dobara banayein (rsvg-convert + ImageMagick).
