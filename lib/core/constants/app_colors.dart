import 'package:flutter/material.dart';

/// Core brand color palette and semantic tokens for YallaCars.
abstract final class AppColors {
  // Brand Core Colors
  static const Color primaryNavy = Color(0xFF101720);
  static const Color accentGold = Color(0xFFF5B400);
  static const Color backgroundWhite = Color(0xFFFFFFFF);
  static const Color surfaceGrey = Color(0xFFF4F6F8);
  static const Color emergencyRed = Color(0xFFEF4444);
  static const Color successGreen = Color(0xFF10B981);

  // Extended Palette & Shades
  static const Color navyLight = Color(0xFF1C2736);
  static const Color navyDark = Color(0xFF0A0F16);
  static const Color goldLight = Color(0xFFFFD147);
  static const Color goldDark = Color(0xFFD19900);
  static const Color goldSoftTint = Color(0x1FF5B400);
  static const Color redSoftTint = Color(0x1FEF4444);
  static const Color greenSoftTint = Color(0x1F10B981);

  // Semantic Light Theme Colors
  static const Color textPrimaryLight = Color(0xFF101720);
  static const Color textSecondaryLight = Color(0xFF64748B);
  static const Color textMutedLight = Color(0xFF94A3B8);
  static const Color borderLight = Color(0xFFE2E8F0);
  static const Color cardLight = Color(0xFFFFFFFF);

  // Semantic Dark Theme Colors
  static const Color darkBackground = Color(0xFF0D131B);
  static const Color darkSurface = Color(0xFF16202D);
  static const Color darkCard = Color(0xFF1C2838);
  static const Color textPrimaryDark = Color(0xFFF8FAFC);
  static const Color textSecondaryDark = Color(0xFF94A3B8);
  static const Color borderDark = Color(0xFF283548);

  // Utility Status Colors
  static const Color warningAmber = Color(0xFFF59E0B);
  static const Color infoBlue = Color(0xFF3B82F6);
}

