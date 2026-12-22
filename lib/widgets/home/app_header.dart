import 'package:flutter/material.dart';

import '../../app/app_scope.dart';
import '../../core/utils/date_utils.dart';
import '../../models/app_enums.dart';
import '../../theme/app_text_styles.dart';
import 'mood_selector.dart';

class AppHeader extends StatelessWidget {
  const AppHeader({
    required this.mood,
    required this.selectedDate,
    required this.onMoodChanged,
    required this.onSettingsTap,
    required this.searchExpanded,
    required this.searchController,
    required this.onSearchTap,
    required this.onSearchChanged,
    required this.onSearchClear,
    required this.coins,
    required this.streak,
    required this.quote,
    super.key,
  });

  final MoodType mood;
  final DateTime selectedDate;
  final ValueChanged<MoodType> onMoodChanged;
  final VoidCallback onSettingsTap;
  final bool searchExpanded;
  final TextEditingController searchController;
  final VoidCallback onSearchTap;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onSearchClear;
  final int coins;
  final int streak;
  final String quote;

  @override
  Widget build(BuildContext context) {
    final palette = AppScope.paletteOf(context);
    final gradient = mood.gradient(palette, dark: Theme.of(context).brightness == Brightness.dark);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: palette.border.withValues(alpha: 0.4)),
        boxShadow: [
          BoxShadow(color: palette.shadow, blurRadius: 16, offset: const Offset(0, 6)),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(18, 16, 18, 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.favorite_rounded, size: 18, color: palette.accentPink),
                          const SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              'Today\'s Little Plans',
                              style: AppTextStyles.display(palette),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        PlannerDateUtils.formatHeaderDate(selectedDate),
                        style: AppTextStyles.body(palette),
                      ),
                      const SizedBox(height: 4),
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 250),
                        child: Text(
                          'Mood: ${mood.label}',
                          key: ValueKey(mood),
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: mood.tint(palette),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                _IconBtn(icon: Icons.palette_outlined, onTap: onSettingsTap),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                _CoinPill(coins: coins),
                const SizedBox(width: 8),
                _StreakPill(streak: streak),
              ],
            ),
            const SizedBox(height: 10),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: Text(
                quote,
                key: ValueKey(quote),
                style: TextStyle(
                  fontSize: 13,
                  fontStyle: FontStyle.italic,
                  color: palette.textSecondary,
                  height: 1.4,
                ),
              ),
            ),
            const SizedBox(height: 12),
            MoodSelector(mood: mood, onChanged: onMoodChanged),
            const SizedBox(height: 10),
            AnimatedCrossFade(
              duration: const Duration(milliseconds: 220),
              crossFadeState: searchExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
              firstChild: _SearchCollapsed(onTap: onSearchTap),
              secondChild: TextField(
                controller: searchController,
                autofocus: true,
                onChanged: onSearchChanged,
                decoration: InputDecoration(
                  hintText: 'Search plans…',
                  prefixIcon: const Icon(Icons.search_rounded, size: 20),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.close_rounded, size: 20),
                    onPressed: onSearchClear,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IconBtn extends StatelessWidget {
  const _IconBtn({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppScope.paletteOf(context);
    return Material(
      color: palette.surface.withValues(alpha: 0.7),
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Icon(icon, size: 22, color: palette.textSecondary),
        ),
      ),
    );
  }
}

class _CoinPill extends StatelessWidget {
  const _CoinPill({required this.coins});
  final int coins;

  @override
  Widget build(BuildContext context) {
    final palette = AppScope.paletteOf(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: palette.accentPink.withValues(alpha: 0.25),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.monetization_on_rounded, size: 14, color: palette.primary),
          const SizedBox(width: 4),
          Text('$coins', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: palette.textPrimary)),
        ],
      ),
    );
  }
}

class _StreakPill extends StatelessWidget {
  const _StreakPill({required this.streak});
  final int streak;

  @override
  Widget build(BuildContext context) {
    final palette = AppScope.paletteOf(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: palette.accentGold.withValues(alpha: 0.22),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.local_fire_department_rounded, size: 14, color: palette.accentGold),
          const SizedBox(width: 4),
          Text('$streak', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: palette.textPrimary)),
        ],
      ),
    );
  }
}

class _SearchCollapsed extends StatelessWidget {
  const _SearchCollapsed({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppScope.paletteOf(context);
    return Material(
      color: palette.surface.withValues(alpha: 0.75),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
          child: Row(
            children: [
              Icon(Icons.search_rounded, size: 18, color: palette.textSecondary),
              const SizedBox(width: 8),
              Text('Search your little plans…', style: TextStyle(fontSize: 13, color: palette.textSecondary)),
            ],
          ),
        ),
      ),
    );
  }
}
