import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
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

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Measora',
      debugShowCheckedModeBanner: false,
      theme: MeasoraTheme.light(),
      darkTheme: MeasoraTheme.dark(),
      themeMode: _themeMode,
      home: HomeScreen(
        isDarkMode: _themeMode == ThemeMode.dark,
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}
