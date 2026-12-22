import 'package:flutter/material.dart';

import '../../app/app_scope.dart';
import '../../theme/app_text_styles.dart';

class SectionTitle extends StatelessWidget {
  const SectionTitle({
    required this.title,
    this.trailing,
    this.icon,
    super.key,
  });

  final String title;
  final Widget? trailing;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final palette = AppScope.paletteOf(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          if (icon != null) ...[
            Icon(icon, size: 18, color: palette.primary),
            const SizedBox(width: 8),
          ],
          Expanded(
            child: Text(title, style: AppTextStyles.title(palette)),
          ),
          ?trailing,
        ],
      ),
    );
  }
}
