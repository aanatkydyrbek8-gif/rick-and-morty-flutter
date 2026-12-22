import 'package:flutter/material.dart' show DateUtils;

class PlannerDateUtils {
  PlannerDateUtils._();

  static DateTime today() => DateUtils.dateOnly(DateTime.now());

  static bool isSameDay(DateTime a, DateTime b) => DateUtils.isSameDay(a, b);

  static List<DateTime> weekDatesFor(DateTime selected) {
    final weekday = selected.weekday;
    final start = selected.subtract(Duration(days: weekday - 1));
    return List.generate(7, (index) => start.add(Duration(days: index)));
  }

  static List<DateTime> daysInMonth(DateTime month) {
    final last = DateTime(month.year, month.month + 1, 0);
    return List.generate(
      last.day,
      (index) => DateTime(month.year, month.month, index + 1),
    );
  }

  static String formatHeaderDate(DateTime date) {
    const weekdays = [
      'Monday', 'Tuesday', 'Wednesday', 'Thursday',
      'Friday', 'Saturday', 'Sunday',
    ];
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December',
    ];
    return '${weekdays[date.weekday - 1]}, ${months[date.month - 1]} ${date.day}';
  }
}
