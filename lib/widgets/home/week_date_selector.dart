import 'package:flutter/material.dart';

import '../../app/app_scope.dart';
import '../../core/utils/date_utils.dart';

class WeekDateSelector extends StatelessWidget {
  const WeekDateSelector({
    required this.dates,
    required this.selectedDate,
    required this.onDateSelected,
    super.key,
  });

  final List<DateTime> dates;
  final DateTime selectedDate;
  final ValueChanged<DateTime> onDateSelected;

  static const _days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  @override
  Widget build(BuildContext context) {
    final palette = AppScope.paletteOf(context);
    final today = PlannerDateUtils.today();

    return SizedBox(
      height: 88,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: dates.length,
        separatorBuilder: (_, index) => const SizedBox(width: 10),
        itemBuilder: (context, i) {
          final date = dates[i];
          final selected = PlannerDateUtils.isSameDay(date, selectedDate);
          final isToday = PlannerDateUtils.isSameDay(date, today);
          return GestureDetector(
            onTap: () => onDateSelected(date),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOut,
              width: 56,
              decoration: BoxDecoration(
                color: selected ? palette.accentPink.withValues(alpha: 0.28) : palette.surface,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: selected
                      ? palette.accentPink.withValues(alpha: 0.55)
                      : isToday
                          ? palette.primary.withValues(alpha: 0.4)
                          : palette.border.withValues(alpha: 0.45),
                  width: selected || isToday ? 1.5 : 1,
                ),
                boxShadow: selected
                    ? [BoxShadow(color: palette.shadow, blurRadius: 10, offset: const Offset(0, 4))]
                    : null,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(_days[date.weekday - 1],
                      style: TextStyle(fontSize: 11, color: selected ? palette.primary : palette.textSecondary)),
                  const SizedBox(height: 4),
                  Text('${date.day}',
                      style: TextStyle(
                        fontSize: selected ? 20 : 18,
                        fontWeight: FontWeight.w700,
                        color: selected ? palette.textPrimary : palette.textSecondary,
                      )),
                  if (isToday)
                    Icon(Icons.favorite, size: 8, color: palette.accentPink),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
