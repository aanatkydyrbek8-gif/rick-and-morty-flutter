import 'package:flutter/foundation.dart';

import '../models/app_enums.dart';

class ThemeController {
  ThemeController({required this.onChanged});

  final VoidCallback onChanged;

  AppThemeColor _themeColor = AppThemeColor.pastelPink;
  bool _isDarkMode = false;

  AppThemeColor get themeColor => _themeColor;
  bool get isDarkMode => _isDarkMode;

  void setThemeColor(AppThemeColor color) {
    if (_themeColor == color) return;
    _themeColor = color;
    onChanged();
  }

  void setDarkMode(bool value) {
    if (_isDarkMode == value) return;
    _isDarkMode = value;
    onChanged();
  }

  void toggleDarkMode() => setDarkMode(!_isDarkMode);
}
