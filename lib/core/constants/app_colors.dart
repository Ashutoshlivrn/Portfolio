import 'package:flutter/material.dart';

/// App color palette designed for high-contrast, award-winning creative technology portfolios.
/// Provides rich dark mode tones (slate/indigo/cyan) and a premium editorial soft ivory light mode.
abstract class AppColors {
  // Dark Theme Palette (Modern Tech Studio)
  static const Color darkBackground = Color(0xFF0B0F19);
  static const Color darkSurface = Color(0xFF111827);
  static const Color darkCard = Color(0xFF1E293B);
  static const Color darkCardHover = Color(0xFF273549);
  static const Color darkBorder = Color(0xFF334155);

  // Light Theme Palette (Premium Editorial Soft Ivory / Apple-grade aesthetic)
  static const Color lightBackground = Color(0xFFFBFBFD);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightCardHover = Color(0xFFF5F5F7);
  static const Color lightBorder = Color(0xFFE5E5EA);

  // Accent & Brand Colors
  static const Color primary = Color(0xFF0066CC); // Editorial Apple Blue / Vibrant Cyan
  static const Color primaryDark = Color(0xFF004499);
  static const Color secondary = Color(0xFF5856D6); // Rich Indigo Purple
  static const Color accent = Color(0xFF34C759); // Vibrant Emerald (Success / Live)
  static const Color warning = Color(0xFFFF9500); // Warm Amber
  static const Color error = Color(0xFFFF3B30); // Vibrant Red

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF0066CC), Color(0xFF5856D6)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [Color(0xFF5856D6), Color(0xFFAF52DE)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cardGlowGradient = LinearGradient(
    colors: [Color(0x220066CC), Color(0x055856D6)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Text Colors - Dark Mode
  static const Color textPrimaryDark = Color(0xFFF8FAFC);
  static const Color textSecondaryDark = Color(0xFF94A3B8);
  static const Color textMutedDark = Color(0xFF64748B);

  // Text Colors - Light Mode (Rich Charcoal)
  static const Color textPrimaryLight = Color(0xFF1D1D1F);
  static const Color textSecondaryLight = Color(0xFF48484A);
  static const Color textMutedLight = Color(0xFF8E8E93);
}
