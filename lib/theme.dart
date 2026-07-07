import 'package:flutter/material.dart';

/// Monetra palette.
class MonetraColors {
  static const background = Color(0xFF120E1E); // deep dark purple / charcoal
  static const surface = Color(0xFF1C1730); // card surface
  static const surfaceAlt = Color(0xFF272040); // slightly lighter chips/fields
  static const income = Color(0xFF00E676); // neon green
  static const expense = Color(0xFFFF5252); // coral red
  static const violet = Color(0xFF7C4DFF); // electric violet (primary action)
  static const textMuted = Color(0xFF9E97B4);
}

/// Colors used to differentiate categories in the donut chart & legend.
const kCategoryPalette = <Color>[
  Color(0xFF7C4DFF),
  Color(0xFF00E676),
  Color(0xFFFF5252),
  Color(0xFF40C4FF),
  Color(0xFFFFD740),
  Color(0xFFFF6E40),
  Color(0xFF69F0AE),
  Color(0xFFB388FF),
];

ThemeData buildMonetraTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: MonetraColors.violet,
    brightness: Brightness.dark,
  ).copyWith(
    surface: MonetraColors.background,
    primary: MonetraColors.violet,
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: MonetraColors.background,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
      foregroundColor: Colors.white,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: MonetraColors.surfaceAlt,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      labelStyle: const TextStyle(color: MonetraColors.textMuted),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: MonetraColors.violet,
        foregroundColor: Colors.white,
        minimumSize: const Size.fromHeight(52),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    ),
  );
}
