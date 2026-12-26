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

  static ThemeData light({bool highContrast = false}) {
    final ink = highContrast ? const Color(0xFF0E0906) : _lightInk;
    final mutedInk = highContrast ? const Color(0xFF3E332B) : _lightMutedInk;
    final outline = highContrast ? const Color(0xFF7B6B5C) : _lightOutline;
    final scheme = ColorScheme.fromSeed(
      seedColor: terracotta,
      brightness: Brightness.light,
      primary: highContrast ? deepClay : terracotta,
      onPrimary: Colors.white,
      secondary: highContrast ? const Color(0xFF0F4C48) : peacockTeal,
      onSecondary: Colors.white,
      tertiary: antiqueBrass,
      surface: _lightSurface,
      onSurface: ink,
      onSurfaceVariant: mutedInk,
      surfaceContainerHighest: _lightContainerHigh,
      outlineVariant: outline,
    );

    final base = ThemeData.light(useMaterial3: true);
    return base.copyWith(
      colorScheme: scheme,
      scaffoldBackgroundColor: _lightSurface,
      textTheme: _buildTextTheme(
        base.textTheme,
        ink: ink,
        mutedInk: mutedInk,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: _lightSurface,
        foregroundColor: ink,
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
          side: BorderSide(
            color: outline,
            width: highContrast ? 1.6 : 1.0,
          ),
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

  static ThemeData dark({bool highContrast = false}) {
    final ink = highContrast ? Colors.white : _darkInk;
    final mutedInk = highContrast ? const Color(0xFFE6D9CA) : _darkMutedInk;
    final outline = highContrast ? const Color(0xFF9E8D7C) : _darkOutline;
    final scheme = ColorScheme.fromSeed(
      seedColor: terracotta,
      brightness: Brightness.dark,
      primary: const Color(0xFFE28258),
      onPrimary: const Color(0xFF21120B),
      secondary: const Color(0xFF59B5AE),
      onSecondary: const Color(0xFF0A2120),
      tertiary: const Color(0xFFDFAD4E),
      surface: highContrast ? const Color(0xFF0C0A09) : _darkSurface,
      onSurface: ink,
      onSurfaceVariant: mutedInk,
      surfaceContainerHighest: _darkContainerHigh,
      outlineVariant: outline,
    );

    final base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      colorScheme: scheme,
      scaffoldBackgroundColor:
          highContrast ? const Color(0xFF0C0A09) : _darkSurface,
      textTheme: _buildTextTheme(
        base.textTheme,
        ink: ink,
        mutedInk: mutedInk,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor:
            highContrast ? const Color(0xFF0C0A09) : _darkSurface,
        foregroundColor: ink,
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
          side: BorderSide(
            color: outline,
            width: highContrast ? 1.6 : 1.0,
          ),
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
