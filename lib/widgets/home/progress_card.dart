import 'package:flutter/material.dart';

import '../../app/app_scope.dart';
import '../../theme/app_text_styles.dart';

class ProgressCard extends StatelessWidget {
  const ProgressCard({
    required this.completed,
    required this.total,
    required this.progress,
    required this.message,
    super.key,
  });

  final int completed;
  final int total;
  final double progress;
  final String message;

  @override
  Widget build(BuildContext context) {
    final palette = AppScope.paletteOf(context);
    final percent = (progress * 100).round();

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [palette.surfaceVariant.withValues(alpha: 0.9), palette.surface],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: palette.border.withValues(alpha: 0.45)),
          boxShadow: [BoxShadow(color: palette.shadow, blurRadius: 14, offset: const Offset(0, 6))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.auto_awesome_rounded, color: palette.primary, size: 20),
                const SizedBox(width: 8),
                Text('Daily Progress', style: AppTextStyles.title(palette)),
                const Spacer(),
                Text('$percent%', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: palette.primary)),
              ],
            ),
            const SizedBox(height: 6),
            Text(total == 0 ? '0 of 0 completed' : '$completed of $total completed',
                style: AppTextStyles.body(palette)),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: progress),
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeOut,
                builder: (_, v, child) => LinearProgressIndicator(
                  value: total == 0 ? 0 : v,
                  minHeight: 10,
                  backgroundColor: palette.border.withValues(alpha: 0.35),
                  color: palette.primary,
                ),
              ),
            ),
            const SizedBox(height: 10),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: Text(message, key: ValueKey(message),
                  style: TextStyle(fontSize: 13, fontStyle: FontStyle.italic, color: palette.textSecondary)),
            ),
          ],
        ),
      ),
    );
  }
}
