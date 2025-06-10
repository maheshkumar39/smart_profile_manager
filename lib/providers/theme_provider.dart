import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.dark;

  ThemeMode get themeMode => _themeMode;

  bool get isDarkMode => _themeMode == ThemeMode.dark;

  void toggleTheme() {
    _themeMode = _themeMode == ThemeMode.light
        ? ThemeMode.dark
        : ThemeMode.light;
    notifyListeners();
  }

  ThemeData get lightTheme {
    return ThemeData(
      primaryColor: const Color(0xFF468C98),
      colorScheme: const ColorScheme.light(
        primary: Color(0xFF468C98),
        secondary: Color(0xFFEE6C4D),
        background: Color(0xFFF5F6F5),
        surface: Color(0xFFFFFFFF),
        error: Color(0xFFD32F2F),
        onPrimary: Color(0xFFFFFFFF),
        onSecondary: Color(0xFFFFFFFF),
        onBackground: Color(0xFF263238),
        onSurface: Color(0xFF263238),
        onError: Color(0xFFFFFFFF),
      ),
      scaffoldBackgroundColor: const Color(0xFFF5F6F5),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.w700,
          color: Color(0xFF263238),
          fontFamily: 'Orbitron',
        ),
        headlineMedium: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Color(0xFF263238),
          fontFamily: 'Orbitron',
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          color: Color(0xFF263238),
          fontFamily: 'Orbitron',
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          color: Color(0xFF607D8B),
          fontFamily: 'Orbitron',
        ),
        labelLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: Color(0xFF263238),
          fontFamily: 'Orbitron',
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: const Color(0xFFFFFFFF),
          shadowColor: const Color(0xFF468C98).withOpacity(0.4),
          surfaceTintColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          elevation: 0,
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            fontFamily: 'Orbitron',
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: const Color(0xFFD32F2F),
          side: const BorderSide(color: Color(0xFFD32F2F), width: 2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            fontFamily: 'Orbitron',
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF468C98), width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFD32F2F)),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFD32F2F), width: 2),
        ),
        labelStyle: const TextStyle(
          color: Color(0xFF607D8B),
          fontFamily: 'Orbitron',
        ),
        filled: true,
        fillColor: const Color(0xFFFFFFFF).withOpacity(0.9),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 16,
        ),
      ),
      cardTheme: CardThemeData(
        color: const Color(0xFFFFFFFF).withOpacity(0.95),
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        surfaceTintColor: Colors.transparent,
      ),
      iconTheme: const IconThemeData(color: Color(0xFF468C98)),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFFF5F6F5),
        foregroundColor: Color(0xFF263238),
        elevation: 0,
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Color(0xFF263238),
          fontFamily: 'Orbitron',
        ),
      ),
    );
  }

  ThemeData get darkTheme {
    return ThemeData(
      primaryColor: const Color(0xFF00A8CC),
      colorScheme: const ColorScheme.dark(
        primary: Color(0xFF00A8CC),
        secondary: Color(0xFFC72C41),
        background: Color(0xFF000000),
        surface: Color(0xFF1C2526),
        error: Color(0xFFFF5252),
        onPrimary: Color(0xFFE0E0E0),
        onSecondary: Color(0xFFE0E0E0),
        onBackground: Color(0xFFE0E0E0),
        onSurface: Color(0xFFE0E0E0),
        onError: Color(0xFFE0E0E0),
      ),
      scaffoldBackgroundColor: const Color(0xFF000000),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.w700,
          color: Color(0xFFE0E0E0),
          fontFamily: 'Orbitron',
        ),
        headlineMedium: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Color(0xFFE0E0E0),
          fontFamily: 'Orbitron',
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          color: Color(0xFFE0E0E0),
          fontFamily: 'Orbitron',
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          color: Color(0xFFB0BEC5),
          fontFamily: 'Orbitron',
        ),
        labelLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: Color(0xFFE0E0E0),
          fontFamily: 'Orbitron',
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: const Color(0xFFE0E0E0),
          shadowColor: const Color(0xFF00A8CC).withOpacity(0.4),
          surfaceTintColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          elevation: 0,
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            fontFamily: 'Orbitron',
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: const Color(0xFFFF5252),
          side: const BorderSide(color: Color(0xFFFF5252), width: 2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            fontFamily: 'Orbitron',
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF455A64)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF00A8CC), width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFFF5252)),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFFF5252), width: 2),
        ),
        labelStyle: const TextStyle(
          color: Color(0xFFB0BEC5),
          fontFamily: 'Orbitron',
        ),
        filled: true,
        fillColor: const Color(0xFF1C2526).withOpacity(0.9),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 16,
        ),
      ),
      cardTheme: CardThemeData(
        color: const Color(0xFF1C2526).withOpacity(0.95),
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        surfaceTintColor: Colors.transparent,
      ),
      iconTheme: const IconThemeData(color: Color(0xFF00A8CC)),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF000000),
        foregroundColor: Color(0xFFE0E0E0),
        elevation: 0,
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Color(0xFFE0E0E0),
          fontFamily: 'Orbitron',
        ),
      ),
    );
  }
}
