// lib/theme/theme_provider.dart
import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier {
  bool _isDark = false; // start light

  ThemeMode get themeMode => _isDark ? ThemeMode.dark : ThemeMode.light;

  void toggle() {
    _isDark = !_isDark;
    notifyListeners();
  }

  // (Optional) expose a read-only flag for UI switches
  bool get isDark => _isDark;
}

// lib/main.dart (core parts only)
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'theme/theme_provider.dart';
// import 'home_page.dart'; // students create this

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>(); // listens for changes

    return MaterialApp(
      title: 'Theme Demo (Provider)',
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: theme.themeMode,
      home: const HomePage(), // students implement this
    );
  }
}

// lib/home_page.dart (only the key parts)
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'theme/theme_provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Provider Theme Switch')),
      body: Center(
        child: SwitchListTile(
          title: Text(theme.isDark ? 'Dark Mode' : 'Light Mode'),
          value: theme.isDark,
          onChanged: (_) {
            // do not use setState here—this is provider’s job:
            context.read<ThemeProvider>().toggle();
          },
        ),
      ),
      // ...maybe add another widget to prove the rebuild
    );
  }
}
