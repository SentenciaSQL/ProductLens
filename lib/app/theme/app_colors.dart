import 'package:flutter/material.dart';

class AppColors {
  const AppColors._();

  static const Color primary = Color(0xFF2F6BFF);
  static const Color primaryDim = Color(0xFF1E4ED8);
  static const Color secondary = Color(0xFF8B45FF);
  static const Color accent = Color(0xFF22D3EE);
  static const Color success = Color(0xFF16A34A);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);

  static const Color lightBackground = Color(0xFFF4F7FC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceAlt = Color(0xFFEEF2FB);
  static const Color lightText = Color(0xFF0B1B33);
  static const Color lightMuted = Color(0xFF5B6B82);

  static const Color darkBackground = Color(0xFF07111F);
  static const Color darkSurface = Color(0xFF101A30);
  static const Color darkSurfaceAlt = Color(0xFF18243C);
  static const Color darkText = Color(0xFFF5F8FF);
  static const Color darkMuted = Color(0xFF9AA8C2);

  static const LinearGradient brandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, Color(0xFF6366F1), secondary],
  );

  static const LinearGradient scanGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, secondary],
  );
}
