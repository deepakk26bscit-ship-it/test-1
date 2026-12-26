import 'package:flutter/material.dart';

/// Clean, culturally inspired Material 3 design system built around warm
/// heritage pigments—sandalwood parchment, kiln terracotta, peacock teal,
/// antique brass, and espresso ink—with generous, readable typography.
class MeasoraTheme {
  // Core warm pigment tokens.
  static const Color terracotta = Color(0xFFB54D28);
  static const Color deepClay = Color(0xFF863218);
  static const Color peacockTeal = Color(0xFF1A6B66);
  static const Color antiqueBrass = Color(0xFFC28B2C);

  // Light mode surfaces & inks (parchment / linen / espresso).
  static const Color _lightSurface = Color(0xFFFBF7F1);
  static const Color _lightCard = Color(0xFFFFFDF9);
  static const Color _lightContainerHigh = Color(0xFFF2E9DC);
  static const Color _lightInk = Color(0xFF241C16);
  static const Color _lightMutedInk = Color(0xFF66574C);
  static const Color _lightOutline = Color(0xFFE5D9C8);

  // Dark mode surfaces & inks (warm charcoal / roasted umber / chalk).
  static const Color _darkSurface = Color(0xFF161210);
  static const Color _darkCard = Color(0xFF211B18);
  static const Color _darkContainerHigh = Color(0xFF2D2520);
  static const Color _darkInk = Color(0xFFF5EDE3);
  static const Color _darkMutedInk = Color(0xFFC2B2A2);
  static const Color _darkOutline = Color(0xFF3A302A);

  static const List<String> _displayFallbacks = ['Georgia', 'serif'];

  static TextTheme _buildTextTheme(
    TextTheme base, {
    required Color ink,
    required Color mutedInk,
  }) {
    return base.copyWith(
      headlineMedium: base.headlineMedium?.copyWith(
        color: ink,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.4,
        height: 1.2,
        fontFamilyFallback: _displayFallbacks,
      ),
      headlineSmall: base.headlineSmall?.copyWith(
        color: ink,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.3,
        height: 1.24,
        fontFamilyFallback: _displayFallbacks,
      ),
      titleLarge: base.titleLarge?.copyWith(
        color: ink,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.15,
        height: 1.28,
        fontFamilyFallback: _displayFallbacks,
      ),
      titleMedium: base.titleMedium?.copyWith(
        color: ink,
        fontWeight: FontWeight.w700,
        height: 1.32,
      ),
      titleSmall: base.titleSmall?.copyWith(
        color: ink,
        fontWeight: FontWeight.w700,
        height: 1.32,
      ),
      bodyLarge: base.bodyLarge?.copyWith(
        color: ink,
        fontSize: 15.5,
        height: 1.56,
        letterSpacing: 0.08,
      ),
      bodyMedium: base.bodyMedium?.copyWith(
        color: ink,
        fontSize: 14.5,
        height: 1.5,
        letterSpacing: 0.05,
      ),
      bodySmall: base.bodySmall?.copyWith(
        color: mutedInk,
        fontSize: 12.5,
        height: 1.4,
      ),
      labelLarge: base.labelLarge?.copyWith(
        fontWeight: FontWeight.w700,
        letterSpacing: 0.15,
      ),
      labelMedium: base.labelMedium?.copyWith(
        fontWeight: FontWeight.w700,
        letterSpacing: 0.4,
      ),
    );
  }

  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(
      seedColor: terracotta,
      brightness: Brightness.light,
      primary: terracotta,
      onPrimary: Colors.white,
      secondary: peacockTeal,
      onSecondary: Colors.white,
      tertiary: antiqueBrass,
      surface: _lightSurface,
      onSurface: _lightInk,
      onSurfaceVariant: _lightMutedInk,
      surfaceContainerHighest: _lightContainerHigh,
      outlineVariant: _lightOutline,
    );

    final base = ThemeData.light(useMaterial3: true);
    return base.copyWith(
      colorScheme: scheme,
      scaffoldBackgroundColor: _lightSurface,
      textTheme: _buildTextTheme(
        base.textTheme,
        ink: _lightInk,
        mutedInk: _lightMutedInk,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: _lightSurface,
        foregroundColor: _lightInk,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: _lightCard,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: const BorderSide(color: _lightOutline),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: _lightCard,
        selectedColor: terracotta.withValues(alpha: 0.14),
        labelStyle: const TextStyle(
          color: _lightInk,
          fontWeight: FontWeight.w600,
          fontSize: 13.5,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
        side: const BorderSide(color: _lightOutline),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: _lightCard,
        indicatorColor: terracotta.withValues(alpha: 0.15),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      dividerTheme: const DividerThemeData(color: _lightOutline, thickness: 1),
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
      primary: const Color(0xFFE28258),
      onPrimary: const Color(0xFF21120B),
      secondary: const Color(0xFF59B5AE),
      onSecondary: const Color(0xFF0A2120),
      tertiary: const Color(0xFFDFAD4E),
      surface: _darkSurface,
      onSurface: _darkInk,
      onSurfaceVariant: _darkMutedInk,
      surfaceContainerHighest: _darkContainerHigh,
      outlineVariant: _darkOutline,
    );

    final base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      colorScheme: scheme,
      scaffoldBackgroundColor: _darkSurface,
      textTheme: _buildTextTheme(
        base.textTheme,
        ink: _darkInk,
        mutedInk: _darkMutedInk,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: _darkSurface,
        foregroundColor: _darkInk,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: _darkCard,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: const BorderSide(color: _darkOutline),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: _darkCard,
        selectedColor: const Color(0xFFE28258).withValues(alpha: 0.24),
        labelStyle: const TextStyle(
          color: _darkInk,
          fontWeight: FontWeight.w600,
          fontSize: 13.5,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
        side: const BorderSide(color: _darkOutline),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: _darkCard,
        indicatorColor: const Color(0xFFE28258).withValues(alpha: 0.22),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      dividerTheme: const DividerThemeData(color: _darkOutline, thickness: 1),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: _darkCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
      ),
    );
  }
}
