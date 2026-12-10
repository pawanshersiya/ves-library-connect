import 'package:flutter/material.dart';

/// Central color palette pulled from the Figma design.
class AppColors {
  AppColors._();

  // Maroon brand colors
  static const Color maroonDark = Color(0xFF5A0E22);
  static const Color maroon = Color(0xFF7A1230);
  static const Color maroonLight = Color(0xFF8E1B3E);

  // Accent
  // static const Color gold = Color(0xFFD3A227);
  static const Color gold = Color(0xFFFCB017);
  static const Color goldSoft = Color(0xFFE7C56A);

  // Neutrals / backgroundsq
  static const Color cream = Color(0xFFFBF1EE);
  static const Color cardWhite = Color(0xFFFFFFFF);
  static const Color pinkTint = Color(0xFFFBE9EA);
  static const Color peachTint = Color(0xFFFBE7D8);

  // Text
  static const Color textPrimary = Color(0xFF5C0F26);
  static const Color textSecondary = Color(0xFF8C6B73);
  static const Color textMuted = Color(0xFFA99299);

  static const LinearGradient maroonGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [maroonDark, maroon, maroonLight],
  );
}
