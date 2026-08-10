import 'package:flutter/material.dart';

class AppColors {
  // Primary - Medical Blue / Teal
  static const Color primary = Color(0xFF008080); // Teal
  static const Color primaryLight = Color(0xFF4DB3B3);
  static const Color primaryDark = Color(0xFF005353);

  // Secondary - Accent Blue
  static const Color secondary = Color(0xFF1E88E5); // Blue
  static const Color secondaryLight = Color(0xFF6AB7FF);
  static const Color secondaryDark = Color(0xFF005CB2);

  // Backgrounds & Surfaces
  static const Color background = Color(0xFFF5F7FA);
  static const Color surface = Colors.white;
  static const Color surfaceVariant = Color(0xFFE9EEF4);

  // Text Colors
  static const Color textPrimary = Color(0xFF2C3E50);
  static const Color textSecondary = Color(0xFF7F8C8D);
  static const Color textLight = Colors.white;

  // Status & Utility Colors
  static const Color success = Color(0xFF2ECC71);
  static const Color warning = Color(0xFFF1C40F);
  static const Color error = Color(0xFFE74C3C);
  static const Color info = Color(0xFF3498DB);

  // Borders & Dividers
  static const Color border = Color(0xFFDCDDE1);
  
  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
