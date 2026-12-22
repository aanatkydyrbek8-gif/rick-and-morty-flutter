import 'package:flutter/material.dart';

import '../../core/extensions/context_extensions.dart';
import '../../models/app_enums.dart';
import '../../state/app_controller.dart';
import '../../models/todo_item.dart';
import '../../widgets/common/celebration_overlay.dart';
import '../../widgets/common/responsive_shell.dart';
import '../../widgets/home/app_header.dart';
import '../../widgets/home/category_chips.dart';
import '../../widgets/home/garden_progress_card.dart';
import '../../widgets/home/pet_companion_card.dart';
import '../../widgets/home/progress_card.dart';
import '../../widgets/home/week_date_selector.dart';
import '../../widgets/tasks/add_task_sheet.dart';
import '../../widgets/tasks/empty_state.dart';
import '../../widgets/tasks/todo_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({this.onOpenSettings, super.key});
  final VoidCallback? onOpenSettings;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _searchExpanded = false;
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _closeSearch() {
    final app = context.app;
    _searchController.clear();
    app.tasks.setSearchQuery('');
    setState(() => _searchExpanded = false);
  }

  void _completeTask(String id) {
    final completed = context.app.toggleTaskComplete(id);
    if (completed && mounted) {
      final msg = context.app.lastCelebrationMessage;
      if (msg != null) context.showCuteSnack(msg);
    }
  }

  @override
  Widget build(BuildContext context) {
    final app = context.app;
    final tasks = app.tasks;
    final filtered = tasks.filteredTasks;
    final hasTasks = tasks.totalForSelectedDay > 0;

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showAddTaskSheet(context),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add plan'),
      ),
      body: Stack(
        children: [
          SafeArea(
            child: ResponsiveShell(
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: AppHeader(
                      mood: app.mood,
                      selectedDate: tasks.selectedDate,
                      onMoodChanged: app.setMood,
                      onSettingsTap: widget.onOpenSettings ?? () {},
                      searchExpanded: _searchExpanded,
                      searchController: _searchController,
                      onSearchTap: () => setState(() => _searchExpanded = true),
                      onSearchChanged: tasks.setSearchQuery,
                      onSearchClear: _closeSearch,
                      coins: app.pinkCoins,
                      streak: app.currentStreak,
                      quote: app.dailyQuote,
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: WeekDateSelector(
                      dates: tasks.weekDatesAroundSelected(),
                      selectedDate: tasks.selectedDate,
                      onDateSelected: tasks.setSelectedDate,
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: GardenProgressCard(
                      stage: app.gardenStage,
                      progress: app.gardenProgress,
                      completions: tasks.lifetimeCompletions,
                      tick: app.celebrationTick,
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: PetCompanionCard(petMood: app.petMood, tick: app.celebrationTick),
                  ),
                  SliverToBoxAdapter(
                    child: CategoryChips(selected: tasks.categoryFilter, onSelected: tasks.setCategoryFilter),
                  ),
                  SliverToBoxAdapter(
                    child: StatusAndSortBar(
                      statusFilter: tasks.statusFilter,
                      sortOption: tasks.sortOption,
                      onStatusChanged: tasks.setStatusFilter,
                      onSortChanged: tasks.setSortOption,
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: ProgressCard(
                      completed: tasks.completedForSelectedDay,
                      total: tasks.totalForSelectedDay,
                      progress: tasks.completionProgress,
                      message: app.motivationalMessage,
                    ),
                  ),
                  ..._taskSlivers(context, filtered: filtered, hasTasks: hasTasks),
                ],
              ),
            ),
          ),
          CelebrationOverlay(tick: app.celebrationTick),
        ],
      ),
    );
  }

  List<Widget> _taskSlivers(BuildContext context, {required List<TodoItem> filtered, required bool hasTasks}) {
    final app = context.app;
    final minH = MediaQuery.sizeOf(context).height * 0.28;

    if (!hasTasks) {
      return [
        SliverToBoxAdapter(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: minH),
            child: TaskEmptyState(
              title: 'No little plans yet',
              subtitle: 'Let\'s plant your first flower.',
              buttonLabel: 'Add your first task',
              onAction: () => showAddTaskSheet(context),
            ),
          ),
        ),
      ];
    }
    if (filtered.isEmpty) {
      return [
        SliverToBoxAdapter(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: minH),
            child: FilteredEmptyState(message: _filterMsg(app)),
          ),
        ),
      ];
    }
    return [
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
        sliver: SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, i) {
              final task = filtered[i];
              return TodoCard(
                key: ValueKey(task.id),
                task: task,
                onToggleComplete: () => _completeTask(task.id),
                onDelete: () => app.tasks.deleteTask(task.id),
                onEdit: () => showAddTaskSheet(context, existing: task),
                onToggleFavorite: () => app.tasks.toggleFavorite(task.id),
              );
            },
            childCount: filtered.length,
          ),
        ),
      ),
    ];
  }

  String _filterMsg(AppController app) {
    if (app.tasks.searchQuery.isNotEmpty) return 'No plans match your search.';
    return switch (app.tasks.statusFilter) {
      TaskStatusFilter.active => 'All caught up — no active plans!',
      TaskStatusFilter.completed => 'Nothing completed yet.',
      TaskStatusFilter.all => 'No plans in this category.',
    };
  }
}
