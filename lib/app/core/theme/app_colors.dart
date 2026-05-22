import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF1E5EFF);
  static const Color primaryDark = Color(0xFF0F2E66);
  static const Color secondary = Color(0xFF18A058);
  static const Color background = Color(0xFFF6F8FC);
  static const Color surface = Colors.white;
  static const Color text = Color(0xFF1F2937);
  static const Color muted = Color(0xFF6B7280);
  static const Color danger = Color(0xFFE11D48);
  static const Color warning = Color(0xFFF59E0B);

  static const Color darkBackground = Color(0xFF0F172A);
  static const Color darkSurface = Color(0xFF111827);
  static const Color darkText = Color(0xFFF8FAFC);
  static const Color darkMuted = Color(0xFFCBD5E1);

  static Color adaptiveSurface(BuildContext context) => Theme.of(context).brightness == Brightness.dark ? darkSurface : surface;
  static Color adaptiveText(BuildContext context) => Theme.of(context).brightness == Brightness.dark ? darkText : text;
  static Color adaptiveMuted(BuildContext context) => Theme.of(context).brightness == Brightness.dark ? darkMuted : muted;
}
