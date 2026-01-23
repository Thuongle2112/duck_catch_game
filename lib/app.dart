import 'package:flutter/material.dart';

/// Root application widget with app-level configuration
class DuckCatchApp extends StatelessWidget {
  const DuckCatchApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Duck Catch',
      debugShowCheckedModeBanner: false,
      theme: _buildTheme(),
      home: const MenuScreen(),
    );
  }

  ThemeData _buildTheme() {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.blue,
        brightness: Brightness.light,
      ),
      useMaterial3: true,
      fontFamily: 'Roboto',
    );
  }
}

/// Placeholder for MenuScreen - will be imported from ui/screens/
class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text('Menu Screen Placeholder'),
      ),
    );
  }
}
