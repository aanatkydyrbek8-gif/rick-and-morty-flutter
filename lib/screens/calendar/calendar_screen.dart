import 'package:flutter/material.dart';

import '../../app/app_scope.dart';
import '../../core/extensions/context_extensions.dart';
import '../../core/utils/date_utils.dart';
import '../../models/app_enums.dart';
import '../../widgets/common/responsive_shell.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  late DateTime _month;

  @override
  void initState() {
    super.initState();
    final now = PlannerDateUtils.today();
    _month = DateTime(now.year, now.month);
  }

  @override
  Widget build(BuildContext context) {
    final app = context.app;
    final palette = AppScope.paletteOf(context);
    final days = PlannerDateUtils.daysInMonth(_month);
    const weekdays = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    final firstWeekday = DateTime(_month.year, _month.month, 1).weekday;

    return SafeArea(
      child: ResponsiveShell(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: () => setState(() => _month = DateTime(_month.year, _month.month - 1)),
                  icon: const Icon(Icons.chevron_left_rounded),
                ),
                Text(
                  '${_month.year} · Month ${_month.month}',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: palette.textPrimary),
                ),
                IconButton(
                  onPressed: () => setState(() => _month = DateTime(_month.year, _month.month + 1)),
                  icon: const Icon(Icons.chevron_right_rounded),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: weekdays.map((d) => Text(d, style: TextStyle(color: palette.textSecondary, fontSize: 12))).toList(),
            ),
            const SizedBox(height: 8),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 7, mainAxisSpacing: 8, crossAxisSpacing: 8),
              itemCount: firstWeekday - 1 + days.length,
              itemBuilder: (_, i) {
                if (i < firstWeekday - 1) return const SizedBox.shrink();
                final day = days[i - (firstWeekday - 1)];
                final bloom = app.tasks.bloomForDate(day);
                final isToday = PlannerDateUtils.isSameDay(day, PlannerDateUtils.today());
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  decoration: BoxDecoration(
                    color: isToday ? palette.accentPink.withValues(alpha: 0.2) : palette.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: palette.border.withValues(alpha: 0.4)),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('${day.day}', style: TextStyle(fontWeight: FontWeight.w600, color: palette.textPrimary, fontSize: 12)),
                      Icon(bloom.icon, size: 14, color: _bloomColor(bloom, palette)),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
            _Legend(palette: palette),
          ],
        ),
      ),
    );
  }

  Color _bloomColor(CalendarBloom bloom, dynamic palette) => switch (bloom) {
        CalendarBloom.empty => palette.textSecondary.withValues(alpha: 0.4),
        CalendarBloom.seed => palette.accentGold,
        CalendarBloom.flower => palette.accentPink,
        CalendarBloom.blossom => palette.primary,
      };
}

class _Legend extends StatelessWidget {
  const _Legend({required this.palette});
  final dynamic palette;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 8,
      children: CalendarBloom.values.map((b) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(b.icon, size: 14, color: palette.textSecondary),
            const SizedBox(width: 4),
            Text(b.name, style: TextStyle(fontSize: 11, color: palette.textSecondary)),
          ],
        );
      }).toList(),
    );
  }
}
