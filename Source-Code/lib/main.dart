import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'state/saved_measurements_store.dart';
import 'theme/measora_theme.dart';

void main() {
  runApp(const MeasoraApp());
}

class MeasoraApp extends StatefulWidget {
  const MeasoraApp({super.key});

  @override
  State<MeasoraApp> createState() => _MeasoraAppState();
}

class _MeasoraAppState extends State<MeasoraApp> {
  ThemeMode _themeMode = ThemeMode.light;
  final SavedMeasurementsStore _savedStore = SavedMeasurementsStore();

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  void dispose() {
    _savedStore.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SavedMeasurementsScope(
      store: _savedStore,
      child: MaterialApp(
        title: 'Measora',
        debugShowCheckedModeBanner: false,
        theme: MeasoraTheme.light(),
        darkTheme: MeasoraTheme.dark(),
        themeMode: _themeMode,
        home: HomeScreen(
          isDarkMode: _themeMode == ThemeMode.dark,
          onToggleTheme: _toggleTheme,
        ),
      ),
    );
  }
}
