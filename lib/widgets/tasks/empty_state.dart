import 'package:flutter/material.dart';

import '../../app/app_scope.dart';
import '../common/pastel_button.dart';

class TaskEmptyState extends StatelessWidget {
  const TaskEmptyState({
    required this.title,
    required this.subtitle,
    required this.buttonLabel,
    required this.onAction,
    this.icon = Icons.spa_rounded,
    super.key,
  });

  final String title;
  final String subtitle;
  final String buttonLabel;
  final VoidCallback onAction;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final palette = AppScope.paletteOf(context);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.8, end: 1),
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeOutBack,
              builder: (_, scale, child) => Transform.scale(scale: scale, child: child),
              child: Container(
                width: 110,
                height: 110,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [palette.surfaceVariant, palette.accentPink.withValues(alpha: 0.25)],
                  ),
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Icon(icon, size: 44, color: palette.primary),
                    Positioned(top: 18, right: 22, child: Icon(Icons.auto_awesome, size: 16, color: palette.accentGold)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(title, textAlign: TextAlign.center,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: palette.textPrimary)),
            const SizedBox(height: 8),
            Text(subtitle, textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15, height: 1.5, color: palette.textSecondary)),
            const SizedBox(height: 24),
            PastelButton(label: buttonLabel, icon: Icons.add_rounded, onPressed: onAction),
          ],
        ),
      ),
    );
  }
}

class FilteredEmptyState extends StatelessWidget {
  const FilteredEmptyState({required this.message, super.key});
  final String message;

  @override
  Widget build(BuildContext context) {
    final palette = AppScope.paletteOf(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.filter_vintage_rounded, size: 48, color: palette.textSecondary.withValues(alpha: 0.5)),
            const SizedBox(height: 16),
            Text(message, textAlign: TextAlign.center, style: TextStyle(fontSize: 15, color: palette.textSecondary)),
          ],
        ),
      ),
    );
  }
}
