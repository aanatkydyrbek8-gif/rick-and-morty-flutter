import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  static TextStyle display(AppPalette palette) => TextStyle(
        fontSize: 26,
        fontWeight: FontWeight.w700,
        color: palette.textPrimary,
        height: 1.2,
        letterSpacing: -0.3,
      );

  static TextStyle title(AppPalette palette) => TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: palette.textPrimary,
      );

  static TextStyle body(AppPalette palette) => TextStyle(
        fontSize: 14,
        color: palette.textSecondary,
        height: 1.45,
      );

  static TextStyle caption(AppPalette palette) => TextStyle(
        fontSize: 12,
        color: palette.textSecondary,
      );

  static TextStyle chip(AppPalette palette, {bool selected = false}) =>
      TextStyle(
        fontSize: 13,
        fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
        color: selected ? palette.primary : palette.textSecondary,
      );
}
