import 'package:flutter/material.dart';

import '../../app/app_scope.dart';
import '../../core/constants/app_constants.dart';
import '../../models/todo_item.dart';
import '../../models/app_enums.dart';
import '../common/responsive_shell.dart';

class TodoCard extends StatelessWidget {
  const TodoCard({
    required this.task,
    required this.onToggleComplete,
    required this.onDelete,
    required this.onEdit,
    required this.onToggleFavorite,
    super.key,
  });

  final TodoItem task;
  final VoidCallback onToggleComplete;
  final VoidCallback onDelete;
  final VoidCallback onEdit;
  final VoidCallback onToggleFavorite;

  @override
  Widget build(BuildContext context) {
    final palette = AppScope.paletteOf(context);

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 250),
      opacity: task.isCompleted ? 0.72 : 1,
      child: Dismissible(
        key: ValueKey('d_${task.id}'),
        direction: DismissDirection.endToStart,
        onDismissed: (_) => onDelete(),
        background: Container(
          alignment: Alignment.centerRight,
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.only(right: 24),
          decoration: BoxDecoration(
            color: palette.accentPink.withValues(alpha: 0.18),
            borderRadius: BorderRadius.circular(22),
          ),
          child: Icon(Icons.delete_outline_rounded, color: palette.accentPink),
        ),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: task.isCompleted ? palette.surfaceVariant : palette.surface,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: task.isImportant
                  ? palette.accentGold.withValues(alpha: 0.5)
                  : palette.border.withValues(alpha: 0.45),
              width: task.isImportant ? 1.5 : 1,
            ),
            boxShadow: [BoxShadow(color: palette.shadow, blurRadius: 12, offset: const Offset(0, 4))],
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 6, 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SoftIconBox(
                  icon: task.category.icon,
                  color: task.category.chipForeground(palette),
                  size: 48,
                  iconSize: 24,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: AnimatedDefaultTextStyle(
                              duration: const Duration(milliseconds: 250),
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: task.isCompleted ? palette.textSecondary : palette.textPrimary,
                                decoration: task.isCompleted ? TextDecoration.lineThrough : null,
                              ),
                              child: Text(task.title),
                            ),
                          ),
                          if (task.isImportant)
                            Icon(Icons.auto_awesome, size: 16, color: palette.accentGold),
                        ],
                      ),
                      if (task.note?.isNotEmpty ?? false) ...[
                        const SizedBox(height: 4),
                        Text(task.note!, maxLines: 2, overflow: TextOverflow.ellipsis,
                            style: TextStyle(fontSize: 13, color: palette.textSecondary)),
                      ],
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          _Chip(task.category.label, task.category.chipColor(palette), task.category.chipForeground(palette)),
                          _Chip(task.priority.label, task.priority.color(palette).withValues(alpha: 0.2), task.priority.color(palette)),
                          if (task.timeLabel != null)
                            _Chip(task.timeLabel!, palette.accentBlue.withValues(alpha: 0.18), palette.textSecondary),
                          if (task.isHabit)
                            _Chip('Habit', palette.primary.withValues(alpha: 0.15), palette.primary),
                          _Chip('+${AppConstants.coinRewardPerTask} coins', palette.accentPink.withValues(alpha: 0.15), palette.primary),
                        ],
                      ),
                    ],
                  ),
                ),
                Column(
                  children: [
                    _CircleBtn(
                      icon: task.isCompleted ? Icons.check_rounded : Icons.circle_outlined,
                      color: task.isCompleted ? palette.accentMint : palette.textSecondary,
                      filled: task.isCompleted,
                      onTap: onToggleComplete,
                    ),
                    _CircleBtn(
                      icon: task.isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                      color: palette.accentPink,
                      filled: task.isFavorite,
                      onTap: onToggleFavorite,
                    ),
                    _CircleBtn(icon: Icons.edit_outlined, color: palette.textSecondary, onTap: onEdit),
                    _CircleBtn(icon: Icons.close_rounded, color: palette.textSecondary, onTap: onDelete),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip(this.label, this.bg, this.fg);
  final String label;
  final Color bg;
  final Color fg;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(10)),
      child: Text(label, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: fg)),
    );
  }
}

class _CircleBtn extends StatelessWidget {
  const _CircleBtn({required this.icon, required this.color, required this.onTap, this.filled = false});
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onTap,
      visualDensity: VisualDensity.compact,
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints(minWidth: 34, minHeight: 34),
      icon: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: filled ? color.withValues(alpha: 0.22) : Colors.transparent,
          border: Border.all(color: filled ? color : color.withValues(alpha: 0.35)),
        ),
        child: Icon(icon, size: 15, color: color),
      ),
    );
  }
}
