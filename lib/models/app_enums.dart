import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';

enum TaskCategory {
  all,
  study,
  health,
  work,
  home,
  selfCare,
  important,
  habit,
}

enum TaskPriority { low, medium, high }

enum TaskStatusFilter { all, active, completed }

enum SortOption { newest, priority, favorites }

enum MoodType { happy, productive, calm, tired, romantic, dreamy }

enum AppThemeColor {
  pastelPink,
  lavender,
  cream,
  mint,
  babyBlue,
  strawberry,
}

enum GardenStage {
  seed,
  sprout,
  flowers,
  pinkGarden,
  butterflies,
  fountain,
  dreamGarden,
}

enum FocusMode { study, night, coffee, sakura }

enum PetMood { sleeping, happy, celebrating, cozy }

enum CalendarBloom { empty, seed, flower, blossom }

extension TaskCategoryX on TaskCategory {
  String get label => switch (this) {
        TaskCategory.all => 'All',
        TaskCategory.study => 'Study',
        TaskCategory.health => 'Health',
        TaskCategory.work => 'Work',
        TaskCategory.home => 'Home',
        TaskCategory.selfCare => 'Self-care',
        TaskCategory.important => 'Important',
        TaskCategory.habit => 'Habit',
      };

  IconData get icon => switch (this) {
        TaskCategory.all => Icons.apps_rounded,
        TaskCategory.study => Icons.menu_book_rounded,
        TaskCategory.health => Icons.favorite_rounded,
        TaskCategory.work => Icons.work_outline_rounded,
        TaskCategory.home => Icons.home_rounded,
        TaskCategory.selfCare => Icons.spa_rounded,
        TaskCategory.important => Icons.auto_awesome_rounded,
        TaskCategory.habit => Icons.repeat_rounded,
      };

  Color chipColor(AppPalette palette) => switch (this) {
        TaskCategory.all => palette.primary.withValues(alpha: 0.15),
        TaskCategory.study => palette.accentBlue.withValues(alpha: 0.22),
        TaskCategory.health => palette.accentPink.withValues(alpha: 0.22),
        TaskCategory.work => palette.accentLavender.withValues(alpha: 0.22),
        TaskCategory.home => palette.accentCream.withValues(alpha: 0.35),
        TaskCategory.selfCare => palette.accentMint.withValues(alpha: 0.25),
        TaskCategory.important => palette.accentGold.withValues(alpha: 0.25),
        TaskCategory.habit => palette.primary.withValues(alpha: 0.18),
      };

  Color chipForeground(AppPalette palette) => switch (this) {
        TaskCategory.all => palette.textPrimary,
        TaskCategory.study => const Color(0xFF5B7FA6),
        TaskCategory.health => const Color(0xFFC76B8A),
        TaskCategory.work => const Color(0xFF7B6FA6),
        TaskCategory.home => const Color(0xFF9A8570),
        TaskCategory.selfCare => const Color(0xFF5A9A82),
        TaskCategory.important => const Color(0xFFB0883E),
        TaskCategory.habit => palette.primary,
      };

  static List<TaskCategory> creatable() => TaskCategory.values
      .where((c) => c != TaskCategory.all)
      .toList(growable: false);
}

extension TaskPriorityX on TaskPriority {
  String get label => switch (this) {
        TaskPriority.low => 'Low',
        TaskPriority.medium => 'Medium',
        TaskPriority.high => 'High',
      };

  Color color(AppPalette palette) => switch (this) {
        TaskPriority.low => palette.accentMint,
        TaskPriority.medium => palette.accentBlue,
        TaskPriority.high => palette.accentPink,
      };

  int get sortWeight => switch (this) {
        TaskPriority.high => 0,
        TaskPriority.medium => 1,
        TaskPriority.low => 2,
      };
}

extension TaskStatusFilterX on TaskStatusFilter {
  String get label => switch (this) {
        TaskStatusFilter.all => 'All',
        TaskStatusFilter.active => 'Active',
        TaskStatusFilter.completed => 'Done',
      };

  IconData get icon => switch (this) {
        TaskStatusFilter.all => Icons.layers_rounded,
        TaskStatusFilter.active => Icons.radio_button_unchecked,
        TaskStatusFilter.completed => Icons.check_circle_outline,
      };
}

extension SortOptionX on SortOption {
  String get label => switch (this) {
        SortOption.newest => 'Newest',
        SortOption.priority => 'Priority',
        SortOption.favorites => 'Favorites',
      };

  IconData get icon => switch (this) {
        SortOption.newest => Icons.schedule_rounded,
        SortOption.priority => Icons.flag_rounded,
        SortOption.favorites => Icons.favorite_rounded,
      };
}

extension MoodTypeX on MoodType {
  String get label => switch (this) {
        MoodType.happy => 'Happy',
        MoodType.productive => 'Productive',
        MoodType.calm => 'Calm',
        MoodType.tired => 'Tired',
        MoodType.romantic => 'Romantic',
        MoodType.dreamy => 'Dreamy',
      };

  String get subtitle => switch (this) {
        MoodType.happy => 'Sunshine in your heart',
        MoodType.productive => 'Ready to bloom',
        MoodType.calm => 'Soft and steady',
        MoodType.tired => 'Gentle rest mode',
        MoodType.romantic => 'Wrapped in pink thoughts',
        MoodType.dreamy => 'Lost in lovely clouds',
      };

  IconData get icon => switch (this) {
        MoodType.happy => Icons.wb_sunny_rounded,
        MoodType.productive => Icons.bolt_rounded,
        MoodType.calm => Icons.water_drop_rounded,
        MoodType.tired => Icons.nightlight_round,
        MoodType.romantic => Icons.favorite_rounded,
        MoodType.dreamy => Icons.auto_awesome_rounded,
      };

  Color tint(AppPalette palette) => switch (this) {
        MoodType.happy => palette.accentGold,
        MoodType.productive => palette.accentLavender,
        MoodType.calm => palette.accentMint,
        MoodType.tired => palette.accentBlue,
        MoodType.romantic => palette.accentPink,
        MoodType.dreamy => palette.accentPeach,
      };

  List<Color> gradient(AppPalette palette, {required bool dark}) {
    final base = tint(palette);
    return [
      base.withValues(alpha: dark ? 0.18 : 0.28),
      palette.background,
    ];
  }
}

extension AppThemeColorX on AppThemeColor {
  String get label => switch (this) {
        AppThemeColor.pastelPink => 'Pastel Pink',
        AppThemeColor.lavender => 'Lavender',
        AppThemeColor.cream => 'Cream',
        AppThemeColor.mint => 'Mint',
        AppThemeColor.babyBlue => 'Baby Blue',
        AppThemeColor.strawberry => 'Strawberry',
      };

  IconData get icon => switch (this) {
        AppThemeColor.pastelPink => Icons.favorite_rounded,
        AppThemeColor.lavender => Icons.auto_awesome_rounded,
        AppThemeColor.cream => Icons.wb_sunny_rounded,
        AppThemeColor.mint => Icons.eco_rounded,
        AppThemeColor.babyBlue => Icons.cloud_rounded,
        AppThemeColor.strawberry => Icons.icecream_rounded,
      };

  AppPalette get lightPalette => switch (this) {
        AppThemeColor.pastelPink => AppPalette.pastelPink,
        AppThemeColor.lavender => AppPalette.lavender,
        AppThemeColor.cream => AppPalette.cream,
        AppThemeColor.mint => AppPalette.mint,
        AppThemeColor.babyBlue => AppPalette.babyBlue,
        AppThemeColor.strawberry => AppPalette.strawberry,
      };
}

extension GardenStageX on GardenStage {
  String get label => switch (this) {
        GardenStage.seed => 'Small Seed',
        GardenStage.sprout => 'Small Plant',
        GardenStage.flowers => 'Flowers',
        GardenStage.pinkGarden => 'Pink Garden',
        GardenStage.butterflies => 'Butterflies',
        GardenStage.fountain => 'Fountain',
        GardenStage.dreamGarden => 'Dream Garden',
      };

  IconData get icon => switch (this) {
        GardenStage.seed => Icons.grain_rounded,
        GardenStage.sprout => Icons.eco_rounded,
        GardenStage.flowers => Icons.local_florist_rounded,
        GardenStage.pinkGarden => Icons.yard_rounded,
        GardenStage.butterflies => Icons.flutter_dash_rounded,
        GardenStage.fountain => Icons.water_rounded,
        GardenStage.dreamGarden => Icons.auto_awesome_rounded,
      };

  static GardenStage fromCompletions(int count) {
    if (count >= 500) return GardenStage.dreamGarden;
    if (count >= 200) return GardenStage.fountain;
    if (count >= 100) return GardenStage.butterflies;
    if (count >= 50) return GardenStage.pinkGarden;
    if (count >= 20) return GardenStage.flowers;
    if (count >= 5) return GardenStage.sprout;
    return GardenStage.seed;
  }

  static int nextThreshold(GardenStage stage) => switch (stage) {
        GardenStage.seed => 5,
        GardenStage.sprout => 20,
        GardenStage.flowers => 50,
        GardenStage.pinkGarden => 100,
        GardenStage.butterflies => 200,
        GardenStage.fountain => 500,
        GardenStage.dreamGarden => 500,
      };
}

extension FocusModeX on FocusMode {
  String get label => switch (this) {
        FocusMode.study => 'Study',
        FocusMode.night => 'Night',
        FocusMode.coffee => 'Coffee',
        FocusMode.sakura => 'Sakura',
      };

  IconData get icon => switch (this) {
        FocusMode.study => Icons.menu_book_rounded,
        FocusMode.night => Icons.nightlight_round,
        FocusMode.coffee => Icons.local_cafe_rounded,
        FocusMode.sakura => Icons.local_florist_rounded,
      };

  List<Color> gradient(AppPalette palette) => switch (this) {
        FocusMode.study => [palette.accentBlue, palette.surfaceVariant],
        FocusMode.night => [const Color(0xFF3D2F45), const Color(0xFF5C4A62)],
        FocusMode.coffee => [palette.accentCream, palette.accentGold],
        FocusMode.sakura => [palette.accentPink, palette.accentPeach],
      };
}

extension CalendarBloomX on CalendarBloom {
  IconData get icon => switch (this) {
        CalendarBloom.empty => Icons.circle_outlined,
        CalendarBloom.seed => Icons.grain_rounded,
        CalendarBloom.flower => Icons.local_florist_rounded,
        CalendarBloom.blossom => Icons.auto_awesome_rounded,
      };
}

extension PetMoodX on PetMood {
  String get message => switch (this) {
        PetMood.sleeping => 'Shhh… bunny is napping.',
        PetMood.happy => 'Yay! You did something lovely!',
        PetMood.celebrating => 'So many wins today!',
        PetMood.cozy => 'Cozy mode activated.',
      };

  IconData get icon => switch (this) {
        PetMood.sleeping => Icons.bedtime_rounded,
        PetMood.happy => Icons.pets_rounded,
        PetMood.celebrating => Icons.celebration_rounded,
        PetMood.cozy => Icons.local_cafe_rounded,
      };
}
