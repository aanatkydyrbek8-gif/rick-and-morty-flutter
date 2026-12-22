import 'package:flutter/material.dart';

import '../models/app_enums.dart';

class AppPalette {
  const AppPalette({
    required this.name,
    required this.primary,
    required this.secondary,
    required this.background,
    required this.surface,
    required this.surfaceVariant,
    required this.glass,
    required this.textPrimary,
    required this.textSecondary,
    required this.accentPink,
    required this.accentLavender,
    required this.accentMint,
    required this.accentBlue,
    required this.accentCream,
    required this.accentGold,
    required this.accentPeach,
    required this.shadow,
    required this.border,
    required this.gradientTop,
    required this.gradientBottom,
  });

  final String name;
  final Color primary;
  final Color secondary;
  final Color background;
  final Color surface;
  final Color surfaceVariant;
  final Color glass;
  final Color textPrimary;
  final Color textSecondary;
  final Color accentPink;
  final Color accentLavender;
  final Color accentMint;
  final Color accentBlue;
  final Color accentCream;
  final Color accentGold;
  final Color accentPeach;
  final Color shadow;
  final Color border;
  final Color gradientTop;
  final Color gradientBottom;

  static const pastelPink = AppPalette(
    name: 'Pastel Pink',
    primary: Color(0xFFE8A0BF),
    secondary: Color(0xFFF5C6D6),
    background: Color(0xFFFFF5F8),
    surface: Color(0xFFFFFBFC),
    surfaceVariant: Color(0xFFFFE8F0),
    glass: Color(0xCCFFF8FA),
    textPrimary: Color(0xFF4A3F47),
    textSecondary: Color(0xFF8E7A85),
    accentPink: Color(0xFFF2B5C9),
    accentLavender: Color(0xFFD4C4F0),
    accentMint: Color(0xFFB8E8D8),
    accentBlue: Color(0xFFB8D8F0),
    accentCream: Color(0xFFFFF0E8),
    accentGold: Color(0xFFF0D4A8),
    accentPeach: Color(0xFFFFD4C8),
    shadow: Color(0x1AE8A0BF),
    border: Color(0xFFF0D0DC),
    gradientTop: Color(0xFFFFE4EE),
    gradientBottom: Color(0xFFFFF5F8),
  );

  static const lavender = AppPalette(
    name: 'Lavender',
    primary: Color(0xFFB8A9E8),
    secondary: Color(0xFFD4CBF5),
    background: Color(0xFFF8F5FF),
    surface: Color(0xFFFFFEFF),
    surfaceVariant: Color(0xFFEDE8FA),
    glass: Color(0xCCFBF9FF),
    textPrimary: Color(0xFF454055),
    textSecondary: Color(0xFF857A95),
    accentPink: Color(0xFFE8C0D8),
    accentLavender: Color(0xFFC8B8F0),
    accentMint: Color(0xFFB8E8DC),
    accentBlue: Color(0xFFB0C8F0),
    accentCream: Color(0xFFFFF2EC),
    accentGold: Color(0xFFE8D0A0),
    accentPeach: Color(0xFFF0D0C8),
    shadow: Color(0x1AB8A9E8),
    border: Color(0xFFE0D8F0),
    gradientTop: Color(0xFFEDE4FF),
    gradientBottom: Color(0xFFF8F5FF),
  );

  static const cream = AppPalette(
    name: 'Cream',
    primary: Color(0xFFD4A882),
    secondary: Color(0xFFE8C8A8),
    background: Color(0xFFFFFAF5),
    surface: Color(0xFFFFFDFB),
    surfaceVariant: Color(0xFFFFF0E5),
    glass: Color(0xCCFFFCF8),
    textPrimary: Color(0xFF4A4038),
    textSecondary: Color(0xFF8E7E72),
    accentPink: Color(0xFFE8C0B8),
    accentLavender: Color(0xFFD8C8E8),
    accentMint: Color(0xFFC8E8D8),
    accentBlue: Color(0xFFB8D0E8),
    accentCream: Color(0xFFFFE8D8),
    accentGold: Color(0xFFE8C890),
    accentPeach: Color(0xFFF0C8B0),
    shadow: Color(0x1AD4A882),
    border: Color(0xFFF0E0D0),
    gradientTop: Color(0xFFFFEFE0),
    gradientBottom: Color(0xFFFFFAF5),
  );

  static const mint = AppPalette(
    name: 'Mint',
    primary: Color(0xFF88C8B0),
    secondary: Color(0xFFB0E0C8),
    background: Color(0xFFF5FFF9),
    surface: Color(0xFFFBFFFD),
    surfaceVariant: Color(0xFFE0F5EC),
    glass: Color(0xCCF8FFFB),
    textPrimary: Color(0xFF384A42),
    textSecondary: Color(0xFF728E82),
    accentPink: Color(0xFFE8C0D0),
    accentLavender: Color(0xFFC8D0F0),
    accentMint: Color(0xFFA8E8D0),
    accentBlue: Color(0xFFB0D8F0),
    accentCream: Color(0xFFFFF5EC),
    accentGold: Color(0xFFE8D8A0),
    accentPeach: Color(0xFFE8D0C0),
    shadow: Color(0x1A88C8B0),
    border: Color(0xFFD0E8DC),
    gradientTop: Color(0xFFDFF5EA),
    gradientBottom: Color(0xFFF5FFF9),
  );

  static const babyBlue = AppPalette(
    name: 'Baby Blue',
    primary: Color(0xFF90B8E0),
    secondary: Color(0xFFB8D4F0),
    background: Color(0xFFF5F9FF),
    surface: Color(0xFFFBFDFF),
    surfaceVariant: Color(0xFFE5F0FA),
    glass: Color(0xCCF7FAFF),
    textPrimary: Color(0xFF384555),
    textSecondary: Color(0xFF728595),
    accentPink: Color(0xFFE8C0D8),
    accentLavender: Color(0xFFC0C8F0),
    accentMint: Color(0xFFB8E8DC),
    accentBlue: Color(0xFFA8D0F0),
    accentCream: Color(0xFFFFF5F0),
    accentGold: Color(0xFFE8D0A8),
    accentPeach: Color(0xFFE8C8C0),
    shadow: Color(0x1A90B8E0),
    border: Color(0xFFD0E0F0),
    gradientTop: Color(0xFFDCEAF8),
    gradientBottom: Color(0xFFF5F9FF),
  );

  static const strawberry = AppPalette(
    name: 'Strawberry',
    primary: Color(0xFFF0889A),
    secondary: Color(0xFFF8B0C0),
    background: Color(0xFFFFF6F8),
    surface: Color(0xFFFFFBFC),
    surfaceVariant: Color(0xFFFFE0E8),
    glass: Color(0xCCFFF5F7),
    textPrimary: Color(0xFF503840),
    textSecondary: Color(0xFF907078),
    accentPink: Color(0xFFFFA8B8),
    accentLavender: Color(0xFFE8C0D8),
    accentMint: Color(0xFFC8E8D8),
    accentBlue: Color(0xFFC0D8F0),
    accentCream: Color(0xFFFFF0E8),
    accentGold: Color(0xFFF0C898),
    accentPeach: Color(0xFFFFC8B8),
    shadow: Color(0x1AF0889A),
    border: Color(0xFFF8D0D8),
    gradientTop: Color(0xFFFFD8E0),
    gradientBottom: Color(0xFFFFF6F8),
  );

  static AppPalette forTheme(AppThemeColor theme, {required bool dark}) {
    final light = theme.lightPalette;
    if (!dark) return light;
    return AppPalette(
      name: '${light.name} Dark',
      primary: light.primary,
      secondary: light.secondary.withValues(alpha: 0.85),
      background: const Color(0xFF2A2230),
      surface: const Color(0xFF352C3C),
      surfaceVariant: const Color(0xFF403648),
      glass: const Color(0x99352C3C),
      textPrimary: const Color(0xFFF5EEF2),
      textSecondary: const Color(0xFFC8B8C4),
      accentPink: light.accentPink,
      accentLavender: light.accentLavender,
      accentMint: light.accentMint,
      accentBlue: light.accentBlue,
      accentCream: const Color(0xFF4A4048),
      accentGold: light.accentGold,
      accentPeach: light.accentPeach,
      shadow: const Color(0x33000000),
      border: const Color(0xFF4A4050),
      gradientTop: const Color(0xFF3A3040),
      gradientBottom: const Color(0xFF2A2230),
    );
  }
}
