import 'package:flutter/material.dart';

import '../../app/app_scope.dart';
import '../../core/extensions/context_extensions.dart';
import '../../models/app_enums.dart';
import '../../widgets/common/responsive_shell.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app = context.app;
    final palette = AppScope.paletteOf(context);
    final weekly = app.weeklyCompletionCounts();
    final maxVal = weekly.reduce((a, b) => a > b ? a : b).clamp(1, 999);

    return SafeArea(
      child: ResponsiveShell(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text('Statistics', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: palette.textPrimary)),
            const SizedBox(height: 20),
            _StatCard(label: 'Total completed', value: '${app.tasks.totalCompletedAllTime()}', palette: palette),
            _StatCard(label: 'Pink Coins', value: '${app.pinkCoins}', palette: palette),
            _StatCard(label: 'Current streak', value: '${app.currentStreak} days', palette: palette),
            _StatCard(label: 'Longest streak', value: '${app.longestStreak} days', palette: palette),
            _StatCard(label: 'Focus time', value: '${app.focus.totalFocusSeconds ~/ 60} min', palette: palette),
            _StatCard(label: 'Garden stage', value: app.gardenStage.label, palette: palette),
            const SizedBox(height: 20),
            Text('This week', style: TextStyle(fontWeight: FontWeight.w600, color: palette.textPrimary)),
            const SizedBox(height: 12),
            SizedBox(
              height: 120,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: List.generate(7, (i) {
                  final h = (weekly[i] / maxVal * 90).clamp(4.0, 90.0);
                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 3),
                      child: AnimatedContainer(
                        duration: Duration(milliseconds: 300 + i * 50),
                        height: h,
                        decoration: BoxDecoration(
                          color: palette.primary.withValues(alpha: 0.35 + i * 0.05),
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.label, required this.value, required this.palette});
  final String label;
  final String value;
  final dynamic palette;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: palette.border.withValues(alpha: 0.4)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: palette.textSecondary)),
          Text(value, style: TextStyle(fontWeight: FontWeight.w700, color: palette.textPrimary)),
        ],
      ),
    );
  }
}
