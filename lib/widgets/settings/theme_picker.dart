import 'package:flutter/material.dart';

import '../../app/app_scope.dart';
import '../../models/app_enums.dart';

class ThemePicker extends StatelessWidget {
  const ThemePicker({required this.selected, required this.onSelected, super.key});

  final AppThemeColor selected;
  final ValueChanged<AppThemeColor> onSelected;

  @override
  Widget build(BuildContext context) {
    final palette = AppScope.paletteOf(context);
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: AppThemeColor.values.map((variant) {
        final isSelected = variant == selected;
        final vp = variant.lightPalette;
        return GestureDetector(
          onTap: () => onSelected(variant),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            width: 96,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: vp.surface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: isSelected ? vp.primary : palette.border.withValues(alpha: 0.5),
                width: isSelected ? 2 : 1,
              ),
            ),
            child: Column(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(colors: [vp.primary, vp.secondary]),
                  ),
                  child: Icon(variant.icon, size: 16, color: Colors.white),
                ),
                const SizedBox(height: 6),
                Text(variant.label, textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 10, fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500)),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
