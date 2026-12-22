import 'app_enums.dart';

class TodoItem {
  const TodoItem({
    required this.id,
    required this.title,
    required this.date,
    required this.createdAt,
    this.note,
    this.category = TaskCategory.selfCare,
    this.priority = TaskPriority.medium,
    this.timeLabel,
    this.isCompleted = false,
    this.isFavorite = false,
    this.isImportant = false,
    this.isHabit = false,
  });

  final String id;
  final String title;
  final String? note;
  final TaskCategory category;
  final TaskPriority priority;
  final String? timeLabel;
  final bool isCompleted;
  final bool isFavorite;
  final bool isImportant;
  final bool isHabit;
  final DateTime date;
  final DateTime createdAt;

  int get coinValue => 10;

  TodoItem copyWith({
    String? id,
    String? title,
    String? note,
    bool clearNote = false,
    TaskCategory? category,
    TaskPriority? priority,
    String? timeLabel,
    bool clearTimeLabel = false,
    bool? isCompleted,
    bool? isFavorite,
    bool? isImportant,
    bool? isHabit,
    DateTime? date,
    DateTime? createdAt,
  }) {
    return TodoItem(
      id: id ?? this.id,
      title: title ?? this.title,
      note: clearNote ? null : (note ?? this.note),
      category: category ?? this.category,
      priority: priority ?? this.priority,
      timeLabel: clearTimeLabel ? null : (timeLabel ?? this.timeLabel),
      isCompleted: isCompleted ?? this.isCompleted,
      isFavorite: isFavorite ?? this.isFavorite,
      isImportant: isImportant ?? this.isImportant,
      isHabit: isHabit ?? this.isHabit,
      date: date ?? this.date,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  bool matchesSearch(String query) {
    if (query.isEmpty) return true;
    final lower = query.toLowerCase();
    return title.toLowerCase().contains(lower) ||
        (note?.toLowerCase().contains(lower) ?? false);
  }

  bool isSameDay(DateTime other) =>
      date.year == other.year &&
      date.month == other.month &&
      date.day == other.day;
}
