import 'package:flutter/material.dart';

abstract final class AppColors {
  // Brand colors
  static const Color primary = Color(0xFF0891B2);
  static const Color primaryLight = Color(0xFF22D3EE);
  static const Color primaryDark = Color(0xFF0E7490);

  // Background / Surface colors - Light
  static const Color lightBackground = Color(0xFFF8FAFC);
  static const Color lightSurface = Colors.white;
  static const Color lightCyan = Color(0xFFE6F6FA);
  static const Color lightBorder = Color(0xFFE2E8F0);

  // Background / Surface colors - Dark
  static const Color darkBackground = Color(0xFF091319);
  static const Color darkSurface = Color(0xFF11222C);
  static const Color darkCyanSurface = Color(0xFF163240);
  static const Color darkBorder = Color(0xFF1E3A4B);

  // Text colors
  static const Color darkText = Color(0xFF0F2530);
  static const Color lightText = Color(0xFFF1F5F9);
  static const Color mutedTextLight = Color(0xFF64748B);
  static const Color mutedTextDark = Color(0xFF94A3B8);

  // Feedback colors
  static const Color error = Color(0xFFE5484D);
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
}
