import 'package:flutter/material.dart';

import '../../app/app_scope.dart';
import '../../models/app_enums.dart';
import '../common/pastel_button.dart';

class CategoryChips extends StatelessWidget {
  const CategoryChips({required this.selected, required this.onSelected, super.key});

  final TaskCategory selected;
  final ValueChanged<TaskCategory> onSelected;

  @override
  Widget build(BuildContext context) {
    final palette = AppScope.paletteOf(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: TaskCategory.values.map((c) {
          final isSelected = c == selected;
          return SoftChip(
            label: c.label,
            icon: c.icon,
            selected: isSelected,
            backgroundColor: isSelected ? c.chipColor(palette) : null,
            foregroundColor: isSelected ? c.chipForeground(palette) : null,
            onTap: () => onSelected(c),
          );
        }).toList(),
      ),
    );
  }
}

class StatusAndSortBar extends StatelessWidget {
  const StatusAndSortBar({
    required this.statusFilter,
    required this.sortOption,
    required this.onStatusChanged,
    required this.onSortChanged,
    super.key,
  });

  final TaskStatusFilter statusFilter;
  final SortOption sortOption;
  final ValueChanged<TaskStatusFilter> onStatusChanged;
  final ValueChanged<SortOption> onSortChanged;

  @override
  Widget build(BuildContext context) {
    final palette = AppScope.paletteOf(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      child: LayoutBuilder(
        builder: (context, c) {
          final narrow = c.maxWidth < 400;
          final status = SegmentedButton<TaskStatusFilter>(
            segments: TaskStatusFilter.values
                .map((f) => ButtonSegment(value: f, label: Text(f.label), icon: Icon(f.icon, size: 15)))
                .toList(),
            selected: {statusFilter},
            onSelectionChanged: (s) => onStatusChanged(s.first),
            style: ButtonStyle(
              backgroundColor: WidgetStateProperty.resolveWith((s) =>
                  s.contains(WidgetState.selected) ? palette.surfaceVariant : palette.surface),
            ),
          );
          final sort = _SortDropdown(value: sortOption, onChanged: onSortChanged);
          if (narrow) {
            return Column(children: [status, const SizedBox(height: 8), sort]);
          }
          return Row(children: [Expanded(child: status), const SizedBox(width: 10), sort]);
        },
      ),
    );
  }
}

class _SortDropdown extends StatelessWidget {
  const _SortDropdown({required this.value, required this.onChanged});
  final SortOption value;
  final ValueChanged<SortOption> onChanged;

  @override
  Widget build(BuildContext context) {
    final palette = AppScope.paletteOf(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: palette.border.withValues(alpha: 0.55)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<SortOption>(
          value: value,
          items: SortOption.values
              .map((o) => DropdownMenuItem(value: o, child: Text(o.label, style: const TextStyle(fontSize: 13))))
              .toList(),
          onChanged: (v) { if (v != null) onChanged(v); },
        ),
      ),
    );
  }
}
