import 'package:flutter/material.dart';

/// Material 3 light and dark themes inspired by parchment, terracotta,
/// deep teal, and antique brass.
class MeasoraTheme {
  static const Color terracotta = Color(0xFFB4532A);
  static const Color terracottaDeep = Color(0xFF8C3A18);
  static const Color teal = Color(0xFF1F6E6C);
  static const Color brass = Color(0xFFC8963E);

  static const Color _lightSurface = Color(0xFFFAF6F0);
  static const Color _lightCard = Color(0xFFFFFDF9);
  static const Color _lightInk = Color(0xFF1E1B18);
  static const Color _lightOutline = Color(0xFFE3D8C8);

  static const Color _darkSurface = Color(0xFF14181F);
  static const Color _darkCard = Color(0xFF1C222B);
  static const Color _darkInk = Color(0xFFF3EFE8);
  static const Color _darkOutline = Color(0xFF2D3542);

  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(
      seedColor: terracotta,
      brightness: Brightness.light,
      primary: terracotta,
      onPrimary: Colors.white,
      secondary: teal,
      onSecondary: Colors.white,
      tertiary: brass,
      surface: _lightSurface,
      onSurface: _lightInk,
      outlineVariant: _lightOutline,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: _lightSurface,
      cardTheme: CardThemeData(
        color: _lightCard,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: _lightOutline),
        ),
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        side: const BorderSide(color: _lightOutline),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: _lightCard,
        indicatorColor: terracotta.withValues(alpha: 0.14),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        surfaceTintColor: Colors.transparent,
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: _lightCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
      ),
    );
  }

  static ThemeData dark() {
    final scheme = ColorScheme.fromSeed(
      seedColor: terracotta,
      brightness: Brightness.dark,
      primary: const Color(0xFFE07A52),
      onPrimary: const Color(0xFF1F120C),
      secondary: const Color(0xFF56B3B0),
      onSecondary: const Color(0xFF0A2120),
      tertiary: const Color(0xFFE0B462),
      surface: _darkSurface,
      onSurface: _darkInk,
      outlineVariant: _darkOutline,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: _darkSurface,
      cardTheme: CardThemeData(
        color: _darkCard,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: _darkOutline),
        ),
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        side: const BorderSide(color: _darkOutline),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: _darkCard,
        indicatorColor: const Color(0xFFE07A52).withValues(alpha: 0.22),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        surfaceTintColor: Colors.transparent,
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: _darkCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
      ),
    );
  }
}
