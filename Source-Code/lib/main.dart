import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'screens/onboarding_screen.dart';
import 'state/app_settings_store.dart';
import 'state/learning_progress_store.dart';
import 'state/saved_measurements_store.dart';
import 'theme/measora_theme.dart';

void main() {
  runApp(const MeasoraApp());
}

class MeasoraApp extends StatefulWidget {
  const MeasoraApp({
    super.key,
    this.showOnboardingInitially = true,
  });

  final bool showOnboardingInitially;

  @override
  State<MeasoraApp> createState() => _MeasoraAppState();
}

class _MeasoraAppState extends State<MeasoraApp> {
  late bool _showOnboarding;
  final AppSettingsStore _settingsStore = AppSettingsStore();
  final SavedMeasurementsStore _savedStore = SavedMeasurementsStore();
  final LearningProgressStore _progressStore = LearningProgressStore();

  @override
  void initState() {
    super.initState();
    _showOnboarding = widget.showOnboardingInitially;
  }

  void _finishOnboarding() {
    setState(() => _showOnboarding = false);
  }

  void _replayOnboarding() {
    setState(() => _showOnboarding = true);
  }

  @override
  void dispose() {
    _settingsStore.dispose();
    _savedStore.dispose();
    _progressStore.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppSettingsScope(
      store: _settingsStore,
      child: LearningProgressScope(
        store: _progressStore,
        child: SavedMeasurementsScope(
          store: _savedStore,
          child: AnimatedBuilder(
            animation: _settingsStore,
            builder: (context, _) {
              final isDark = _settingsStore.themeMode == ThemeMode.dark;
              return MaterialApp(
                title: 'Measora',
                debugShowCheckedModeBanner: false,
                theme: MeasoraTheme.light(
                  highContrast: _settingsStore.highContrast,
                ),
                darkTheme: MeasoraTheme.dark(
                  highContrast: _settingsStore.highContrast,
                ),
                themeMode: _settingsStore.themeMode,
                builder: (context, child) {
                  final media = MediaQuery.of(context);
                  return MediaQuery(
                    data: media.copyWith(
                      textScaler: TextScaler.linear(_settingsStore.textScale),
                      highContrast: _settingsStore.highContrast,
                      disableAnimations: _settingsStore.reduceMotion,
                    ),
                    child: child ?? const SizedBox.shrink(),
                  );
                },
                home: _showOnboarding
                    ? OnboardingScreen(onFinish: _finishOnboarding)
                    : HomeScreen(
                        isDarkMode: isDark,
                        onToggleTheme: _settingsStore.toggleLightDark,
                        onShowTour: _replayOnboarding,
                      ),
              );
            },
          ),
        ),
      ),
    );
  }
}
