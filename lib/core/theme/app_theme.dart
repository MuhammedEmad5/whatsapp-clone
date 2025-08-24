import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primarySwatch: MaterialColor(
      AppConstants.whatsappGreen,
      <int, Color>{
        50: const Color(0xFFE8F5E8),
        100: const Color(0xFFC8E6C9),
        200: const Color(0xFFA5D6A7),
        300: const Color(0xFF81C784),
        400: const Color(0xFF66BB6A),
        500: const Color(AppConstants.whatsappGreen),
        600: const Color(0xFF43A047),
        700: const Color(0xFF388E3C),
        800: const Color(0xFF2E7D32),
        900: const Color(0xFF1B5E20),
      },
    ),
    primaryColor: const Color(AppConstants.whatsappGreen),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(AppConstants.whatsappTeal),
      foregroundColor: Colors.white,
      elevation: 1,
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: Color(AppConstants.whatsappGreen),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Color(AppConstants.whatsappTeal),
      selectedItemColor: Colors.white,
      unselectedItemColor: Colors.white70,
    ),
    cardTheme: const CardThemeData(
      color: Colors.white,
      elevation: 1,
    ),
    scaffoldBackgroundColor: Colors.white,
  );

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primarySwatch: MaterialColor(
      AppConstants.whatsappGreen,
      <int, Color>{
        50: const Color(0xFFE8F5E8),
        100: const Color(0xFFC8E6C9),
        200: const Color(0xFFA5D6A7),
        300: const Color(0xFF81C784),
        400: const Color(0xFF66BB6A),
        500: const Color(AppConstants.whatsappGreen),
        600: const Color(0xFF43A047),
        700: const Color(0xFF388E3C),
        800: const Color(0xFF2E7D32),
        900: const Color(0xFF1B5E20),
      },
    ),
    primaryColor: const Color(AppConstants.whatsappGreen),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF2A2F32),
      foregroundColor: Colors.white,
      elevation: 1,
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: Color(AppConstants.whatsappGreen),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Color(0xFF2A2F32),
      selectedItemColor: Color(AppConstants.whatsappGreen),
      unselectedItemColor: Colors.white70,
    ),
    cardTheme: const CardThemeData(
      color: Color(0xFF1E2428),
      elevation: 1,
    ),
    scaffoldBackgroundColor: const Color(0xFF121B22),
  );
}