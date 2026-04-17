import 'package:flutter/material.dart';

class AppColors {
  // Neon Accents
  static const Color neonBlue = Color(0xFF00D4FF);
  static const Color neonGreen = Color(0xFF00FF88);
  static const Color neonPurple = Color(0xFFBB86FC);
  static const Color neonPink = Color(0xFFFF006E);

  // Dark Theme Colors
  static const Color darkBg = Color(0xFF0A0E27);
  static const Color darkCard = Color(0xFF1A1E35);
  static const Color darkBorder = Color(0xFF404060);
  static const Color darkText = Color(0xFFFFFFFF);
  static const Color darkTextSecondary = Color(0xFFB0B0B0);

  // Light Theme Colors
  static const Color lightBg = Color(0xFFF8FAFB);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightText = Color(0xFF1A1A1A);
  static const Color lightTextSecondary = Color(0xFF666666);

  // Status Colors
  static const Color success = Color(0xFF00FF88);
  static const Color warning = Color(0xFFFFB84D);
  static const Color error = Color(0xFFFF3333);
  static const Color info = Color(0xFF00D4FF);

  // Gradient Colors
  static const List<Color> neonGradient = [
    Color(0xFF00D4FF),
    Color(0xFF00FF88),
  ];

  static const List<Color> darkGradient = [
    Color(0xFF00D4FF),
    Color(0xFFBB86FC),
  ];

  // Transparency variants
  static Color neonBlueTransparent = const Color(0xFF00D4FF).withOpacity(0.15);
  static Color neonGreenTransparent = const Color(0xFF00FF88).withOpacity(0.15);
}
