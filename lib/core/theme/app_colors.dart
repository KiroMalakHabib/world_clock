import 'package:flutter/material.dart';

abstract final class AppColors {
  // Primary
  static const primary = Color(0xFF1A73E8);
  static const primaryDark = Color(0xFF8AB4F8);

  // Day/Night gradients
  static const dayStart = Color(0xFF87CEEB);
  static const dayEnd = Color(0xFFFFF8E1);
  static const nightStart = Color(0xFF1A237E);
  static const nightEnd = Color(0xFF311B92);

  // Surface
  static const surfaceLight = Color(0xFFF8F9FA);
  static const surfaceDark = Color(0xFF1E1E1E);

  // Clock
  static const clockFace = Color(0xFFF5F5F5);
  static const clockFaceDark = Color(0xFF2C2C2C);
  static const clockHand = Color(0xFF333333);
  static const clockHandDark = Color(0xFFE0E0E0);
  static const clockSecondHand = Color(0xFFE53935);

  // Business hours
  static const businessHours = Color(0xFF4CAF50);
  static const outsideHours = Color(0xFFBDBDBD);
}
