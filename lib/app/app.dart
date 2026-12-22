import 'package:flutter/material.dart';

import '../app/app_routes.dart';
import '../app/app_scope.dart';
import '../core/constants/app_constants.dart';
import '../screens/calendar/calendar_screen.dart';
import '../screens/diary/diary_screen.dart';
import '../screens/focus/focus_screen.dart';
import '../screens/habits/habits_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/settings/settings_screen.dart';
import '../screens/stats/stats_screen.dart';
import '../state/app_controller.dart';
import '../theme/app_theme.dart';

class PlannerApp extends StatelessWidget {
  const PlannerApp({required this.controller, super.key});

  final AppController controller;

  @override
  Widget build(BuildContext context) {
    return AppScope(
      controller: controller,
      child: ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          final theme = controller.theme;
          return MaterialApp(
            title: AppConstants.appName,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.build(themeColor: theme.themeColor, dark: false),
            darkTheme: AppTheme.build(themeColor: theme.themeColor, dark: true),
            themeMode: theme.isDarkMode ? ThemeMode.dark : ThemeMode.light,
            home: const MainShell(),
            routes: {
              AppRoutes.diary: (_) => const DiaryScreen(),
              AppRoutes.stats: (_) => const StatsScreen(),
            },
          );
        },
      ),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  void _openSettings() => setState(() => _index = 4);

  @override
  Widget build(BuildContext context) {
    final palette = AppScope.paletteOf(context);

    return Scaffold(
      backgroundColor: palette.background,
      extendBody: true,
      body: IndexedStack(
        index: _index,
        children: [
          HomeScreen(onOpenSettings: _openSettings),
          const HabitsScreen(),
          const FocusScreen(),
          const CalendarScreen(),
          const SettingsScreen(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.today_outlined),
            selectedIcon: Icon(Icons.today_rounded),
            label: 'Today',
          ),
          NavigationDestination(
            icon: Icon(Icons.repeat_outlined),
            selectedIcon: Icon(Icons.repeat_rounded),
            label: 'Habits',
          ),
          NavigationDestination(
            icon: Icon(Icons.timer_outlined),
            selectedIcon: Icon(Icons.timer_rounded),
            label: 'Focus',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month_rounded),
            label: 'Calendar',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings_rounded),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
