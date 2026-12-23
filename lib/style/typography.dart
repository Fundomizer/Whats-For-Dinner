import 'package:flutter/material.dart';

class AppTypography {
  static TextStyle get displayLarge =>
      const TextStyle(fontSize: 32, fontWeight: FontWeight.w600);

  static TextStyle get headlineLarge =>
      const TextStyle(fontSize: 22, fontWeight: FontWeight.w500);

  static TextStyle get headlineMedium =>
      const TextStyle(fontSize: 18, fontWeight: FontWeight.w600);

  static TextStyle get titleLarge =>
      const TextStyle(fontSize: 24, fontWeight: FontWeight.w500);

  static TextStyle get bodyLarge =>
      const TextStyle(fontSize: 16, fontWeight: FontWeight.w400, height: 1.5);

  static TextStyle get bodyMedium =>
      const TextStyle(fontSize: 14, fontWeight: FontWeight.w400, height: 1.4);

  static TextStyle get labelSmall =>
      const TextStyle(fontSize: 12, fontWeight: FontWeight.w500);

  static TextStyle get captions =>
      const TextStyle(fontSize: 11, fontWeight: FontWeight.w400);
}
