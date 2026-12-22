import 'package:flutter/material.dart';

import '../../app/app_scope.dart';
import '../../app/app_routes.dart';
import '../../core/extensions/context_extensions.dart';
import '../../widgets/common/responsive_shell.dart';
import '../../widgets/home/mood_selector.dart';
import '../../widgets/settings/theme_picker.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  static const _reminders = [
    'Time to make your future self proud.',
    'Let\'s finish today\'s little plans.',
    'One task at a time.',
    'Your garden is waiting.',
  ];

  @override
  Widget build(BuildContext context) {
    final app = context.app;
    final palette = AppScope.paletteOf(context);

    return SafeArea(
      child: ResponsiveShell(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text('Settings', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: palette.textPrimary)),
            Text('Make it yours', style: TextStyle(color: palette.textSecondary)),
            const SizedBox(height: 20),
            _Card(
              child: ThemePicker(
                selected: app.theme.themeColor,
                onSelected: app.theme.setThemeColor,
              ),
            ),
            const SizedBox(height: 12),
            _Card(
              child: SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Dark mode'),
                subtitle: const Text('Soft plum & mauve tones'),
                value: app.theme.isDarkMode,
                onChanged: app.theme.setDarkMode,
              ),
            ),
            const SizedBox(height: 12),
            _Card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Mood', style: TextStyle(fontWeight: FontWeight.w600, color: palette.textPrimary)),
                  const SizedBox(height: 10),
                  MoodSelector(mood: app.mood, onChanged: app.setMood),
                ],
              ),
            ),
            const SizedBox(height: 12),
            _Card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('More', style: TextStyle(fontWeight: FontWeight.w600, color: palette.textPrimary)),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(Icons.book_rounded, color: palette.primary),
                    title: const Text('Diary'),
                    onTap: () => Navigator.pushNamed(context, AppRoutes.diary),
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(Icons.bar_chart_rounded, color: palette.primary),
                    title: const Text('Statistics'),
                    onTap: () => Navigator.pushNamed(context, AppRoutes.stats),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            _Card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Gentle reminders', style: TextStyle(fontWeight: FontWeight.w600, color: palette.textPrimary)),
                  const SizedBox(height: 8),
                  ..._reminders.map((r) => Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Row(
                          children: [
                            Icon(Icons.notifications_none_rounded, size: 16, color: palette.accentPink),
                            const SizedBox(width: 8),
                            Expanded(child: Text(r, style: TextStyle(fontSize: 13, color: palette.textSecondary))),
                          ],
                        ),
                      )),
                ],
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () {
                app.resetAll();
                context.showCuteSnack('Demo data reset.');
              },
              child: const Text('Reset demo data'),
            ),
            const SizedBox(height: 12),
            _Card(
              child: Text(
                'Today\'s Little Plans — a soft coquette planner. All data stays on this device.',
                style: TextStyle(fontSize: 13, height: 1.5, color: palette.textSecondary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final palette = AppScope.paletteOf(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: palette.border.withValues(alpha: 0.45)),
      ),
      child: child,
    );
  }
}
