import 'package:flutter/material.dart';
import 'package:whatsfordinner/style/typography.dart';

class AppTheme {
  static const Color primary = Color.fromRGBO(82, 117, 83, 1);
  static const Color secondary = Color.fromRGBO(238, 202, 193, 1);
  static const Color tertiary = Color.fromRGBO(240, 194, 150, 1);
  static const Color surface = Color.fromRGBO(255, 252, 247, 1);
  static const Color text = Color.fromRGBO(52, 50, 47, 1);
  static const Color error = Color.fromRGBO(182, 78, 69, 1);

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme:
        ColorScheme.fromSeed(
          seedColor: primary,
          brightness: Brightness.light,
          surface: surface,
        ).copyWith(
          primary: primary,
          onPrimary: Colors.white,
          secondary: secondary,
          onSecondary: Colors.white,
          tertiary: tertiary,
          onTertiary: text,
          surface: surface,
          onSurface: text,
          error: error,
          onError: Colors.white,
        ),
    textTheme: TextTheme(
      displayLarge: AppTypography.displayLarge,
      headlineLarge: AppTypography.headlineLarge,
      headlineMedium: AppTypography.headlineLarge,
      titleLarge: AppTypography.titleLarge,
      bodyLarge: AppTypography.bodyLarge,
      bodyMedium: AppTypography.bodyMedium,
      labelSmall: AppTypography.labelSmall,
    ),
  );
}
