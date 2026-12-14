import 'package:flutter/material.dart';

/// Edible travel visual system.
/// Milk-white background, glossy black text/buttons and neon turquoise accents.
abstract final class AppColors {
  static const Color background = Color(0xFFFAF8F2); // süt beyazı
  static const Color backgroundDeep = Color(0xFF0A0A0A);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceStrong = Color(0xFFF4F1E8);
  static const Color surfaceDeep = Color(0xFFE9E5D8);
  static const Color surfaceMint = Color(0xFFFFFFFF);

  static const Color primary = Color(0xFF00E5CC); // neon turkuaz
  static const Color primaryDark = Color(0xFF0A0A0A); // parlak siyah
  static const Color primarySoft = Color(0xFFB4F8F0);

  static const Color textPrimary = Color(0xFF000000);
  static const Color textMuted = Color(0xFF1A1A1A);
  static const Color textLight = Color(0xFF3A3A3A);
  static const Color border = Color(0xFFCFCABA);
  static const Color divider = Color(0xFFE6E2D6);

  static const Color orange = Color(0xFFF28C38);
  static const Color orangeSoft = Color(0xFFFFE3C7);
  static const Color freshGreen = Color(0xFF39C77A);
  static const Color greenSoft = Color(0xFFC8F1D9);
  static const Color darkNavy = Color(0xFF0A0A0A);
  static const Color darkCharcoal = Color(0xFF1C1C1E);

  static const Color success = Color(0xFF0F8A5F);
  static const Color warning = Color(0xFFD98A16);
  static const Color error = Color(0xFFC94E4E);
  static const Color info = Color(0xFF277EB0);

  static const Color turquoise = Color(0xFF00C9B4);
  static const Color turquoiseDark = primaryDark;
  static const Color turquoiseLight = Color(0xFF7DF5E7);
  static const Color tealAccent = primary;
  static const Color orangeDark = Color(0xFFD97623);
  static const Color orangeLight = Color(0xFFFFD2AA);
  static const Color peachy = orange;
  static const Color greenDark = Color(0xFF167B5C);
  static const Color greenLight = Color(0xFF70DCA4);
  static const Color emerald = Color(0xFF126A53);
  static const Color lightGray = Color(0xFFF1EEE4);
  static const Color mediumGray = border;
  static const Color gray = Color(0xFF8A8678);
  static const Color darkGray = Color(0xFF111111);
  static const Color textBrightBlack = Color(0xFF111111);
  static const Color textSoftWhite = Color(0xFFE6E6E6);
  static const Color textDark = textPrimary;
  static const Color backgroundWhite = surfaceMint;
  static const Color backgroundLight = surface;
  static const Color backgroundGray = Color(0xFFEFEBDF);
  static const Color darkBackground = darkNavy;

  static const LinearGradient gradientBrand = LinearGradient(
    colors: [Color(0xFF0A0A0A), Color(0xFF2B2B2E)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient gradientTurquoiseToGreen = LinearGradient(
    colors: [Color(0xFF0A0A0A), Color(0xFF2B2B2E)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient gradientOrangeToTurquoise = LinearGradient(
    colors: [orange, primary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient gradientGreenToOrange = LinearGradient(
    colors: [freshGreen, orange],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient gradientPremium = LinearGradient(
    colors: [primary, orange, freshGreen],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
