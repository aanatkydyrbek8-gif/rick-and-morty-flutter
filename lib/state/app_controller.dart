import 'package:flutter/material.dart';

import '../core/constants/app_constants.dart';
import '../core/utils/date_utils.dart';
import '../models/achievement.dart';
import '../models/app_enums.dart';
import '../models/diary_entry.dart';
import '../theme/app_colors.dart';
import 'focus_controller.dart';
import 'task_controller.dart';
import 'theme_controller.dart';

class AppController extends ChangeNotifier {
  AppController() {
    tasks = TaskController(onChanged: notifyListeners);
    theme = ThemeController(onChanged: notifyListeners);
    focus = FocusController(onChanged: notifyListeners);
    _achievements = _defaultAchievements();
  }

  late final TaskController tasks;
  late final ThemeController theme;
  late final FocusController focus;

  MoodType _mood = MoodType.happy;
  int _pinkCoins = 0;
  int _celebrationTick = 0;
  String? _lastCelebrationMessage;
  final Map<String, DiaryEntry> _diaryEntries = {};
  late List<Achievement> _achievements;

  MoodType get mood => _mood;
  int get pinkCoins => _pinkCoins;
  int get celebrationTick => _celebrationTick;
  String? get lastCelebrationMessage => _lastCelebrationMessage;
  List<Achievement> get achievements => List.unmodifiable(_achievements);
  List<DiaryEntry> get diaryEntries =>
      _diaryEntries.values.toList(growable: false);

  AppPalette get palette => AppPalette.forTheme(
        theme.themeColor,
        dark: theme.isDarkMode,
      );

  GardenStage get gardenStage =>
      GardenStageX.fromCompletions(tasks.lifetimeCompletions);

  double get gardenProgress {
    final stage = gardenStage;
    final next = GardenStageX.nextThreshold(stage);
    if (stage == GardenStage.dreamGarden) return 1;
    final prev = _prevThreshold(stage);
    final range = next - prev;
    if (range <= 0) return 1;
    return ((tasks.lifetimeCompletions - prev) / range).clamp(0.0, 1.0);
  }

  int _prevThreshold(GardenStage stage) => switch (stage) {
        GardenStage.seed => 0,
        GardenStage.sprout => 5,
        GardenStage.flowers => 20,
        GardenStage.pinkGarden => 50,
        GardenStage.butterflies => 100,
        GardenStage.fountain => 200,
        GardenStage.dreamGarden => 500,
      };

  PetMood get petMood {
    if (_mood == MoodType.tired) return PetMood.cozy;
    final completed = tasks.completedForSelectedDay;
    final total = tasks.totalForSelectedDay;
    if (total == 0) return PetMood.sleeping;
    if (completed >= 3 || completed == total && total > 0) {
      return PetMood.celebrating;
    }
    if (completed >= 1) return PetMood.happy;
    return PetMood.sleeping;
  }

  int get currentStreak {
    var streak = 0;
    var day = PlannerDateUtils.today();
    while (_hasCompletedOn(day)) {
      streak++;
      day = day.subtract(const Duration(days: 1));
    }
    return streak;
  }

  int get longestStreak {
    final days = tasks.tasks
        .where((t) => t.isCompleted)
        .map((t) => DateTime(t.date.year, t.date.month, t.date.day))
        .toSet()
        .toList()
      ..sort();
    if (days.isEmpty) return 0;
    var longest = 1;
    var current = 1;
    for (var i = 1; i < days.length; i++) {
      if (days[i].difference(days[i - 1]).inDays == 1) {
        current++;
        longest = current > longest ? current : longest;
      } else {
        current = 1;
      }
    }
    return longest;
  }

  bool _hasCompletedOn(DateTime day) =>
      tasks.tasks.any((t) => t.isCompleted && t.isSameDay(day));

  String get dailyQuote {
    final progress = tasks.completionProgress;
    if (progress >= 1 && tasks.totalForSelectedDay > 0) {
      return 'Everything is blooming today.';
    }
    if (progress >= 0.5) return 'You\'re doing lovely.';
    return switch (_mood) {
      MoodType.happy => 'You are becoming the person you dreamed of.',
      MoodType.productive => 'Small progress is still progress.',
      MoodType.calm => 'One little task at a time.',
      MoodType.tired => 'A soft start is still a start.',
      MoodType.romantic => 'I\'m proud of you.',
      MoodType.dreamy => 'A soft start is still a start.',
    };
  }

  String get motivationalMessage {
    if (tasks.totalForSelectedDay == 0) {
      return 'A soft start is still a start.';
    }
    final p = tasks.completionProgress;
    if (p >= 1) return 'Everything is blooming today.';
    if (p >= 0.5) return 'You\'re doing lovely.';
    return 'A soft start is still a start.';
  }

  void setMood(MoodType mood) {
    if (_mood == mood) return;
    _mood = mood;
    notifyListeners();
  }

  bool toggleTaskComplete(String id) {
    final completed = tasks.toggleComplete(id);
    if (completed) {
      _pinkCoins += AppConstants.coinRewardPerTask;
      _celebrationTick++;
      _lastCelebrationMessage =
          '+${AppConstants.coinRewardPerTask} Pink Coins. Your garden is blooming.';
      _updateAchievements();
    } else {
      _pinkCoins =
          (_pinkCoins - AppConstants.coinRewardPerTask).clamp(0, 999999);
    }
    return completed;
  }

  void clearCelebrationMessage() => _lastCelebrationMessage = null;

  DiaryEntry? diaryForDate(DateTime date) {
    final key = _diaryKey(date);
    return _diaryEntries[key];
  }

  void saveDiary(DateTime date, String text) {
    final key = _diaryKey(date);
    _diaryEntries[key] = DiaryEntry(
      date: DateTime(date.year, date.month, date.day),
      text: text.trim(),
      updatedAt: DateTime.now(),
    );
    notifyListeners();
  }

  String _diaryKey(DateTime date) =>
      '${date.year}-${date.month}-${date.day}';

  List<int> weeklyCompletionCounts() {
    final today = PlannerDateUtils.today();
    return List.generate(7, (i) {
      final day = today.subtract(Duration(days: 6 - i));
      return tasks
          .tasksForDate(day)
          .where((t) => t.isCompleted)
          .length;
    });
  }

  void resetAll() {
    tasks.reset();
    _pinkCoins = 0;
    _mood = MoodType.happy;
    _diaryEntries.clear();
    _achievements = _defaultAchievements();
    focus.reset();
    notifyListeners();
  }

  void _updateAchievements() {
    _achievements = _achievements
        .map(
          (a) => a.copyWith(unlocked: _pinkCoins >= a.requiredCoins),
        )
        .toList();
  }

  List<Achievement> _defaultAchievements() => const [
        Achievement(
          id: 'coins_50',
          title: 'Pink Beginner',
          description: 'Earn 50 Pink Coins',
          icon: Icons.favorite_rounded,
          requiredCoins: 50,
        ),
        Achievement(
          id: 'coins_100',
          title: 'Garden Friend',
          description: 'Earn 100 Pink Coins',
          icon: Icons.local_florist_rounded,
          requiredCoins: 100,
        ),
        Achievement(
          id: 'coins_250',
          title: 'Coquette Queen',
          description: 'Earn 250 Pink Coins',
          icon: Icons.auto_awesome_rounded,
          requiredCoins: 250,
        ),
      ];

  @override
  void dispose() {
    focus.dispose();
    super.dispose();
  }
}
