import 'package:flutter/material.dart';

/// Reactive store for theme, text scaling, and accessibility preferences.
class AppSettingsStore extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;
  double _textScale = 1.0;
  bool _highContrast = false;
  bool _reduceMotion = false;

  ThemeMode get themeMode => _themeMode;
  double get textScale => _textScale;
  bool get highContrast => _highContrast;
  bool get reduceMotion => _reduceMotion;

  void setThemeMode(ThemeMode mode) {
    if (_themeMode != mode) {
      _themeMode = mode;
      notifyListeners();
    }
  }

  void toggleLightDark() {
    _themeMode =
        _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }

  void setTextScale(double scale) {
    final clamped = scale.clamp(0.85, 1.35);
    if (_textScale != clamped) {
      _textScale = clamped;
      notifyListeners();
    }
  }

  void setHighContrast(bool value) {
    if (_highContrast != value) {
      _highContrast = value;
      notifyListeners();
    }
  }

  void setReduceMotion(bool value) {
    if (_reduceMotion != value) {
      _reduceMotion = value;
      notifyListeners();
    }
  }

  void resetDefaults() {
    _themeMode = ThemeMode.light;
    _textScale = 1.0;
    _highContrast = false;
    _reduceMotion = false;
    notifyListeners();
  }
}

/// Provides [AppSettingsStore] reactively across the widget tree.
class AppSettingsScope extends InheritedNotifier<AppSettingsStore> {
  const AppSettingsScope({
    super.key,
    required AppSettingsStore store,
    required super.child,
  }) : super(notifier: store);

  static AppSettingsStore of(BuildContext context) {
    final scope =
        context.dependOnInheritedWidgetOfExactType<AppSettingsScope>();
    assert(scope != null, 'AppSettingsScope not found in context');
    return scope!.notifier!;
  }
}
