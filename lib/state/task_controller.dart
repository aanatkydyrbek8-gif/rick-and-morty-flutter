import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' show DateUtils;

import '../core/utils/date_utils.dart';
import '../models/app_enums.dart';
import '../models/todo_item.dart';

class TaskController {
  TaskController({required this.onChanged});

  final VoidCallback onChanged;

  final List<TodoItem> _tasks = [];
  int _idCounter = 0;

  DateTime _selectedDate = PlannerDateUtils.today();
  TaskCategory _categoryFilter = TaskCategory.all;
  TaskStatusFilter _statusFilter = TaskStatusFilter.all;
  SortOption _sortOption = SortOption.newest;
  String _searchQuery = '';
  int _lifetimeCompletions = 0;

  List<TodoItem> get tasks => List.unmodifiable(_tasks);
  DateTime get selectedDate => _selectedDate;
  TaskCategory get categoryFilter => _categoryFilter;
  TaskStatusFilter get statusFilter => _statusFilter;
  SortOption get sortOption => _sortOption;
  String get searchQuery => _searchQuery;
  int get lifetimeCompletions => _lifetimeCompletions;

  void setSelectedDate(DateTime date) {
    _selectedDate = DateUtils.dateOnly(date);
    onChanged();
  }

  void setCategoryFilter(TaskCategory category) {
    if (_categoryFilter == category) return;
    _categoryFilter = category;
    onChanged();
  }

  void setStatusFilter(TaskStatusFilter filter) {
    if (_statusFilter == filter) return;
    _statusFilter = filter;
    onChanged();
  }

  void setSortOption(SortOption option) {
    if (_sortOption == option) return;
    _sortOption = option;
    onChanged();
  }

  void setSearchQuery(String query) {
    if (_searchQuery == query) return;
    _searchQuery = query;
    onChanged();
  }

  String _newId() => 'task_${_idCounter++}';

  void addTask(TodoItem task) {
    _tasks.insert(0, task);
    onChanged();
  }

  void updateTask(TodoItem updated) {
    final index = _tasks.indexWhere((t) => t.id == updated.id);
    if (index == -1) return;
    _tasks[index] = updated;
    onChanged();
  }

  void deleteTask(String id) {
    final task = _tasks.firstWhere((t) => t.id == id);
    if (task.isCompleted) {
      _lifetimeCompletions = (_lifetimeCompletions - 1).clamp(0, 999999);
    }
    _tasks.removeWhere((t) => t.id == id);
    onChanged();
  }

  /// Returns true when a task was just marked complete (for coin reward).
  bool toggleComplete(String id) {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index == -1) return false;
    final task = _tasks[index];
    final nowComplete = !task.isCompleted;
    _tasks[index] = task.copyWith(isCompleted: nowComplete);
    if (nowComplete) {
      _lifetimeCompletions++;
    } else {
      _lifetimeCompletions = (_lifetimeCompletions - 1).clamp(0, 999999);
    }
    onChanged();
    return nowComplete;
  }

  void toggleFavorite(String id) {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index == -1) return;
    final task = _tasks[index];
    _tasks[index] = task.copyWith(isFavorite: !task.isFavorite);
    onChanged();
  }

  List<TodoItem> tasksForDate(DateTime date) =>
      _tasks.where((t) => t.isSameDay(date)).toList(growable: false);

  List<TodoItem> get filteredTasks =>
      _applyFilters(_tasks.where((t) => t.isSameDay(_selectedDate)));

  List<TodoItem> get filteredHabits => _applyFilters(
        _tasks.where((t) => t.isHabit),
        includeCategoryFilter: false,
      );

  List<TodoItem> _applyFilters(
    Iterable<TodoItem> source, {
    bool includeCategoryFilter = true,
  }) {
    var result = source.toList();
    if (_searchQuery.isNotEmpty) {
      result = result.where((t) => t.matchesSearch(_searchQuery)).toList();
    }
    if (includeCategoryFilter && _categoryFilter != TaskCategory.all) {
      result = result.where((t) => t.category == _categoryFilter).toList();
    }
    result = switch (_statusFilter) {
      TaskStatusFilter.all => result,
      TaskStatusFilter.active => result.where((t) => !t.isCompleted).toList(),
      TaskStatusFilter.completed =>
        result.where((t) => t.isCompleted).toList(),
    };
    result.sort(_compareTasks);
    return result;
  }

  int _compareTasks(TodoItem a, TodoItem b) => switch (_sortOption) {
        SortOption.newest => b.createdAt.compareTo(a.createdAt),
        SortOption.priority =>
          a.priority.sortWeight.compareTo(b.priority.sortWeight),
        SortOption.favorites => _compareBool(b.isFavorite, a.isFavorite),
      };

  int _compareBool(bool a, bool b) {
    if (a == b) return 0;
    return a ? -1 : 1;
  }

  int get totalForSelectedDay =>
      _tasks.where((t) => t.isSameDay(_selectedDate)).length;

  int get completedForSelectedDay => _tasks
      .where((t) => t.isSameDay(_selectedDate) && t.isCompleted)
      .length;

  double get completionProgress {
    if (totalForSelectedDay == 0) return 0;
    return completedForSelectedDay / totalForSelectedDay;
  }

  int totalCompletedAllTime() =>
      _tasks.where((t) => t.isCompleted).length;

  CalendarBloom bloomForDate(DateTime date) {
    final dayTasks = tasksForDate(date);
    if (dayTasks.isEmpty) return CalendarBloom.empty;
    final completed = dayTasks.where((t) => t.isCompleted).length;
    if (completed == dayTasks.length && dayTasks.isNotEmpty) {
      return CalendarBloom.blossom;
    }
    if (completed >= 3) return CalendarBloom.flower;
    if (completed >= 1) return CalendarBloom.seed;
    return CalendarBloom.empty;
  }

  TodoItem createTask({
    required String title,
    String? note,
    required TaskCategory category,
    required TaskPriority priority,
    String? timeLabel,
    required bool isHabit,
    required bool isImportant,
    required bool isFavorite,
    DateTime? date,
  }) {
    final now = DateTime.now();
    return TodoItem(
      id: _newId(),
      title: title.trim(),
      note: note?.trim().isEmpty ?? true ? null : note!.trim(),
      category: category,
      priority: priority,
      timeLabel: timeLabel?.trim().isEmpty ?? true ? null : timeLabel!.trim(),
      isHabit: isHabit,
      isImportant: isImportant,
      isFavorite: isFavorite,
      date: DateUtils.dateOnly(date ?? _selectedDate),
      createdAt: now,
    );
  }

  List<DateTime> weekDatesAroundSelected() =>
      PlannerDateUtils.weekDatesFor(_selectedDate);

  void reset() {
    _tasks.clear();
    _idCounter = 0;
    _lifetimeCompletions = 0;
    _categoryFilter = TaskCategory.all;
    _statusFilter = TaskStatusFilter.all;
    _sortOption = SortOption.newest;
    _searchQuery = '';
    onChanged();
  }
}
