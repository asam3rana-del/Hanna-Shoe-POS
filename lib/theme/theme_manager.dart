import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Poori app ka ek hi palette (light ya dark) — Hanna Bakery "Cocoa & Mulberry".
/// Saari screens/widgets `ThemeManager.palette` se rang leti hain (Step 2 migration poori).
/// `AppColors` mein ab sirf `fade()` / `fadeDark()` helpers bache hain.
@immutable
class AppPalette {
  final Color bg, cardWhite, navy, teal, red, textDark, textMuted, border, amber, fieldFill;
  // AppColors se migrate hue extra rang. `navyInk` = navy jab text/icon/border ke tor par use ho (dark mode mein saaf dikhe);
  // `navy` sirf header/button jaisi surfaces ke liye.
  final Color navyInk, navyLight, tealDark, redDark, blue, orange, purple;
  final Color headerSubtitleColor, headerBadgeOverlay, savedHighlightBg;

  // Flat-minimal design system: har category ka soft "chip" background + matching icon/text rang.
  final Color flatPurpleBg, flatPurpleFg, flatCoralBg, flatCoralFg, flatBlueBg, flatBlueFg;
  final Color flatPinkBg, flatPinkFg, flatTealBg, flatTealFg, flatAmberBg, flatAmberFg;

  const AppPalette({
    required this.bg, required this.cardWhite, required this.navy, required this.teal, required this.red,
    required this.textDark, required this.textMuted, required this.border, required this.amber,
    required this.fieldFill, required this.headerSubtitleColor, required this.headerBadgeOverlay,
    required this.savedHighlightBg,
    required this.navyInk, required this.navyLight, required this.tealDark, required this.redDark,
    required this.blue, required this.orange, required this.purple,
    required this.flatPurpleBg, required this.flatPurpleFg, required this.flatCoralBg, required this.flatCoralFg,
    required this.flatBlueBg, required this.flatBlueFg, required this.flatPinkBg, required this.flatPinkFg,
    required this.flatTealBg, required this.flatTealFg, required this.flatAmberBg, required this.flatAmberFg,
  });
}

class ThemeManager {
  ThemeManager._();

  static const _keyDarkMode = 'dark_mode';

  // Hanna Bakery POS — "Cocoa & Mulberry" executive palette (HD premium, gold nahi):
  // dark chocolate / plum-cocoa surfaces + mulberry-berry accent, cream (light) ya matte cocoa-black (dark).
  // Series mein alag pehchan: POS navy, Pharmacy teal, Installment violet, Fitness gold — Bakery mulberry.
  // Error / "dena hai" ka laal (orange-red) jaan boojh kar mulberry se door rakha hai taake ghalti na lage.
  // NOTE: purane naam (navy / teal) wahi rakhe taake 70+ screens bina tabdeeli naya rang lein:
  //   navy  = header / button surface (dark cocoa)      teal = main accent (mulberry)
  //   navyInk = navy jab text / icon ho (light: plum-cocoa, dark: rose)
  static const light = AppPalette(
    bg: Color(0xFFF7F1EE), cardWhite: Color(0xFFFFFDFC), navy: Color(0xFF2A161C), teal: Color(0xFFA12D6C),
    red: Color(0xFFD2452F), textDark: Color(0xFF24161B), textMuted: Color(0xFF86747A), border: Color(0xFFECDFE0),
    amber: Color(0xFFC97A12), fieldFill: Color(0xFFFAF4F3), headerSubtitleColor: Color(0xFFF2C6DA),
    headerBadgeOverlay: Color(0x26FFFFFF), savedHighlightBg: Color(0xFFFAE6EF),
    navyInk: Color(0xFF4A2433), navyLight: Color(0xFF4A2A36), tealDark: Color(0xFF7E1F53), redDark: Color(0xFFA9341F),
    blue: Color(0xFF2F6FB0), orange: Color(0xFFD98A1C), purple: Color(0xFF6E4AA0),
    flatPurpleBg: Color(0xFFEEE8F6), flatPurpleFg: Color(0xFF5E3F8F), // lavender
    flatCoralBg: Color(0xFFFBE6DF), flatCoralFg: Color(0xFFB2401F), // terracotta (nuqsan / dena)
    flatBlueBg: Color(0xFFE3ECF4), flatBlueFg: Color(0xFF2B5D86), // slate
    flatPinkBg: Color(0xFFF8E3EE), flatPinkFg: Color(0xFF962864), // mulberry (cake orders)
    flatTealBg: Color(0xFFE1F1E7), flatTealFg: Color(0xFF2B7A4B), // pistachio (wusool / theek)
    flatAmberBg: Color(0xFFF8EBD4), flatAmberFg: Color(0xFF9A6512), // caramel (production)
  );

  static const dark = AppPalette(
    bg: Color(0xFF0F0A0C), cardWhite: Color(0xFF1B1215), navy: Color(0xFF2A161C), teal: Color(0xFFF08CC0),
    red: Color(0xFFFF7D6B), textDark: Color(0xFFF7EEF0), textMuted: Color(0xFFA8969B), border: Color(0xFF30232A),
    amber: Color(0xFFF0A94A), fieldFill: Color(0xFF22171B), headerSubtitleColor: Color(0xFFF2C6DA),
    headerBadgeOverlay: Color(0x26FFFFFF), savedHighlightBg: Color(0xFF2E1A24),
    navyInk: Color(0xFFF5B8D6), navyLight: Color(0xFF4A2A36), tealDark: Color(0xFFC96A9C), redDark: Color(0xFFE0583F),
    blue: Color(0xFF7FB0E6), orange: Color(0xFFF2B45C), purple: Color(0xFFC3A6EC),
    flatPurpleBg: Color(0xFF2E2540), flatPurpleFg: Color(0xFFD7C6F2),
    flatCoralBg: Color(0xFF44241B), flatCoralFg: Color(0xFFF7BFA9),
    flatBlueBg: Color(0xFF1C2B38), flatBlueFg: Color(0xFFB9D3EA),
    flatPinkBg: Color(0xFF42192F), flatPinkFg: Color(0xFFF6BBD8),
    flatTealBg: Color(0xFF1B3325), flatTealFg: Color(0xFFA8DEB8),
    flatAmberBg: Color(0xFF3E2C12), flatAmberFg: Color(0xFFF2CF8A),
  );

  /// Premium gradient (hero header / desktop top bar / screen header): dark cocoa -> plum-cocoa.
  static const heroTop = Color(0xFF1A0E12);
  static const heroBottom = Color(0xFF41202E);

  /// Hero / gehre surfaces par accent (berry-rose) aur us par likhne ka rang.
  /// (Naam purane hain — "gold" ab Bakery ka mulberry-rose accent hai; sirf gehre background par istemal.)
  static const gold = Color(0xFFF29AC6);
  static const goldSoft = Color(0xFFF9D3E6);
  static const onGold = Color(0xFF1F0E16);
  static const cream = Color(0xFFF8EFEA);

  /// Accent (palette.teal) wale button par likhne ka rang: light mode mein accent gehra (safed text),
  /// dark mode mein halka (gehra text).
  static Color get onAccent => isDark.value ? onGold : const Color(0xFFFFFFFF);

  /// MaterialApp is par listen karta hai — toggle par poori app dobara banti hai.
  static final ValueNotifier<bool> isDark = ValueNotifier<bool>(true); // Fitness jaisa: dark default

  static AppPalette get palette => isDark.value ? dark : light;

  static Future<void> load() async {
    final p = await SharedPreferences.getInstance();
    isDark.value = p.getBool(_keyDarkMode) ?? true;
  }

  static Future<void> setDarkMode(bool enabled) async {
    final p = await SharedPreferences.getInstance();
    await p.setBool(_keyDarkMode, enabled);
    isDark.value = enabled;
  }

  /// Current setting ulat kar naya value wapas deta hai.
  static Future<bool> toggleDarkMode() async {
    final v = !isDark.value;
    await setDarkMode(v);
    return v;
  }
}
