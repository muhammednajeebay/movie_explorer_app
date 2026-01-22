import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color primary = Color(0xFFEA3D27);
  static const Color background = Color(0xFF1B0B0E);
  static const Color surface = Color(0xFF2A161A);
  static const Color onBackground = Colors.white;
  static const Color onSurface = Color(0xFFB3B3B3);
  static const Color success = Color(0xFF4CAF50);
  static const Color cardBg = Color(0xFF231215);
}

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: AppColors.primary,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primary,
        surface: AppColors.surface,
        onSurface: AppColors.onBackground,
        onPrimary: Colors.white,
      ),
      textTheme: GoogleFonts.outfitTextTheme(
        const TextTheme(
          displayLarge: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: AppColors.onBackground,
          ),
          displayMedium: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: AppColors.onBackground,
          ),
          titleLarge: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: AppColors.onBackground,
          ),
          bodyLarge: TextStyle(fontSize: 16, color: AppColors.onBackground),
          bodyMedium: TextStyle(fontSize: 14, color: AppColors.onSurface),
        ),
      ),
    );
  }
}
