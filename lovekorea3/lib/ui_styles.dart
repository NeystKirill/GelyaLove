import 'package:flutter/material.dart';

class UIStyles {
  static const Color bg = Color(0xFF0E136A);
  static const Color accent = Color(0xFF8E0C42);
  static const Color white = Colors.white;

  static const double circleSizeFactor = 0.26; // relative to width
  static const double circleInnerPadding = 0.0;
  static const double logoFontSizeFactor = 0.18; // relative to width

  static const double radiusLarge = 14.0;
  static const BoxShadow softShadow = BoxShadow(
    color: Color(0x22000000),
    blurRadius: 8,
    offset: Offset(0, 4),
  );

  // helpers
  static double logoSize(double w) => w * circleSizeFactor;
  static double logoFontSize(double w) => w * logoFontSizeFactor;
}
