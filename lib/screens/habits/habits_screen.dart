import 'package:flutter/material.dart';

import '../../app/app_scope.dart';
import '../../core/extensions/context_extensions.dart';
import '../../widgets/common/responsive_shell.dart';
import '../../widgets/tasks/add_task_sheet.dart';
import '../../widgets/tasks/empty_state.dart';
import '../../widgets/tasks/todo_card.dart';

class HabitsScreen extends StatelessWidget {
  const HabitsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app = context.app;
    final habits = app.tasks.filteredHabits;
    final total = app.tasks.tasks.where((t) => t.isHabit).length;
    final done = app.tasks.tasks.where((t) => t.isHabit && t.isCompleted).length;
    final palette = AppScope.paletteOf(context);

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showAddTaskSheet(context, defaultIsHabit: true),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add habit'),
      ),
      body: SafeArea(
        child: ResponsiveShell(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Habit Garden', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: palette.textPrimary)),
                    Text('Nurture your daily rituals', style: TextStyle(color: palette.textSecondary)),
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: palette.surfaceVariant.withValues(alpha: 0.6),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('$done of $total habits done today',
                              style: TextStyle(fontWeight: FontWeight.w600, color: palette.textPrimary)),
                          const SizedBox(height: 8),
                          LinearProgressIndicator(
                            value: total == 0 ? 0 : done / total,
                            minHeight: 8,
                            backgroundColor: palette.border.withValues(alpha: 0.3),
                            color: palette.accentMint,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: habits.isEmpty
                    ? TaskEmptyState(
                        title: 'No habits yet',
                        subtitle: 'Gentle routines bloom with time.',
                        buttonLabel: 'Add a habit',
                        icon: Icons.repeat_rounded,
                        onAction: () => showAddTaskSheet(context, defaultIsHabit: true),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
                        itemCount: habits.length,
                        itemBuilder: (_, i) {
                          final task = habits[i];
                          return TodoCard(
                            key: ValueKey(task.id),
                            task: task,
                            onToggleComplete: () {
                              final c = app.toggleTaskComplete(task.id);
                              if (c) context.showCuteSnack(app.lastCelebrationMessage ?? '+10 Pink Coins!');
                            },
                            onDelete: () => app.tasks.deleteTask(task.id),
                            onEdit: () => showAddTaskSheet(context, existing: task),
                            onToggleFavorite: () => app.tasks.toggleFavorite(task.id),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
