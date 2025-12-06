import 'package:flutter/material.dart';

class AppColors {
  // Zinc-like Palette
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF09090B);

  static const Color zinc50 = Color(0xFFFAFAFA);
  static const Color zinc100 = Color(0xFFF4F4F5);
  static const Color zinc200 = Color(0xFFE4E4E7);
  static const Color zinc300 = Color(0xFFD4D4D8);
  static const Color zinc400 = Color(0xFFA1A1AA);
  static const Color zinc500 = Color(0xFF71717A);
  static const Color zinc600 = Color(0xFF52525B);
  static const Color zinc700 = Color(0xFF3F3F46);
  static const Color zinc800 = Color(0xFF27272A);
  static const Color zinc900 = Color(0xFF18181B);
  static const Color zinc950 = Color(0xFF09090B);

  // Semantic Colors
  static const Color primary = zinc900; // Dark mode: White
  static const Color primaryForeground = white; // Dark mode: Black

  static const Color secondary = zinc100; // Dark mode: Zinc800
  static const Color secondaryForeground = zinc900; // Dark mode: Zinc50

  static const Color destructive = Color(0xFFEF4444);
  static const Color destructiveForeground = white;

  static const Color muted = zinc100;
  static const Color mutedForeground = zinc500;

  static const Color accent = zinc100;
  static const Color accentForeground = zinc900;

  static const Color border = zinc200;
  static const Color input = zinc200;
  static const Color ring = zinc950; // Dark mode: Zinc300
}
