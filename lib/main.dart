import 'package:flutter/material.dart';
import 'core/constants/app_colors.dart';
import 'screens/auth/splash_screen.dart';

void main() {
  runApp(const TravelerApp());
}

class TravelerApp extends StatelessWidget {
  const TravelerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Traveler App',
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: ThemePalette.primary,
        colorScheme: ColorScheme.fromSeed(
          seedColor: ThemePalette.primary,
          primary: ThemePalette.primary,
        ),
        scaffoldBackgroundColor: ThemePalette.background,
        fontFamily: 'Roboto',
      ),
      home: const AppBootScreen(),
    );
  }
}
