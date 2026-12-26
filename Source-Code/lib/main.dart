import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'screens/onboarding_screen.dart';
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
  ThemeMode _themeMode = ThemeMode.light;
  late bool _showOnboarding;
  final SavedMeasurementsStore _savedStore = SavedMeasurementsStore();
  final LearningProgressStore _progressStore = LearningProgressStore();

  @override
  void initState() {
    super.initState();
    _showOnboarding = widget.showOnboardingInitially;
  }

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  void _finishOnboarding() {
    setState(() => _showOnboarding = false);
  }

  void _replayOnboarding() {
    setState(() => _showOnboarding = true);
  }

  @override
  void dispose() {
    _savedStore.dispose();
    _progressStore.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LearningProgressScope(
      store: _progressStore,
      child: SavedMeasurementsScope(
        store: _savedStore,
        child: MaterialApp(
          title: 'Measora',
          debugShowCheckedModeBanner: false,
          theme: MeasoraTheme.light(),
          darkTheme: MeasoraTheme.dark(),
          themeMode: _themeMode,
          home: _showOnboarding
              ? OnboardingScreen(onFinish: _finishOnboarding)
              : HomeScreen(
                  isDarkMode: _themeMode == ThemeMode.dark,
                  onToggleTheme: _toggleTheme,
                  onShowTour: _replayOnboarding,
                ),
        ),
      ),
    );
  }
}
