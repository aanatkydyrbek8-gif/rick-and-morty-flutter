import 'package:flutter/material.dart';

import '../../app/app_scope.dart';
import '../../models/app_enums.dart';
import '../../models/todo_item.dart';

Future<void> showAddTaskSheet(BuildContext context, {TodoItem? existing, bool defaultIsHabit = false}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => AddTaskSheet(existing: existing, defaultIsHabit: defaultIsHabit),
  );
}

class AddTaskSheet extends StatefulWidget {
  const AddTaskSheet({this.existing, this.defaultIsHabit = false, super.key});
  final TodoItem? existing;
  final bool defaultIsHabit;
  bool get isEditing => existing != null;

  @override
  State<AddTaskSheet> createState() => _AddTaskSheetState();
}

class _AddTaskSheetState extends State<AddTaskSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _title;
  late final TextEditingController _note;
  late final TextEditingController _time;
  late TaskCategory _category;
  late TaskPriority _priority;
  late bool _isHabit;
  late bool _isImportant;
  late bool _isFavorite;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _title = TextEditingController(text: e?.title ?? '');
    _note = TextEditingController(text: e?.note ?? '');
    _time = TextEditingController(text: e?.timeLabel ?? '');
    _category = e?.category ?? TaskCategory.selfCare;
    _priority = e?.priority ?? TaskPriority.medium;
    _isHabit = e?.isHabit ?? widget.defaultIsHabit;
    _isImportant = e?.isImportant ?? false;
    _isFavorite = e?.isFavorite ?? false;
  }

  @override
  void dispose() {
    _title.dispose();
    _note.dispose();
    _time.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final app = AppScope.of(context);
    final title = _title.text.trim();
    final note = _note.text.trim();
    final time = _time.text.trim();

    if (widget.isEditing) {
      app.tasks.updateTask(widget.existing!.copyWith(
        title: title,
        note: note.isEmpty ? null : note,
        clearNote: note.isEmpty,
        category: _category,
        priority: _priority,
        timeLabel: time.isEmpty ? null : time,
        clearTimeLabel: time.isEmpty,
        isHabit: _isHabit,
        isImportant: _isImportant,
        isFavorite: _isFavorite,
      ));
    } else {
      app.tasks.addTask(app.tasks.createTask(
        title: title,
        note: note.isEmpty ? null : note,
        category: _category,
        priority: _priority,
        timeLabel: time.isEmpty ? null : time,
        isHabit: _isHabit,
        isImportant: _isImportant,
        isFavorite: _isFavorite,
      ));
    }
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppScope.paletteOf(context);
    final bottom = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(widget.isEditing ? 'Edit little plan' : 'New little plan',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: palette.textPrimary)),
              const SizedBox(height: 16),
              TextFormField(
                controller: _title,
                decoration: const InputDecoration(labelText: 'Task title', hintText: 'Something lovely…'),
                validator: (v) => v == null || v.trim().isEmpty ? 'Please enter a title' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(controller: _note, maxLines: 2, decoration: const InputDecoration(labelText: 'Note')),
              const SizedBox(height: 12),
              TextFormField(controller: _time, decoration: const InputDecoration(labelText: 'Time', hintText: '08:00')),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: TaskCategoryX.creatable().map((c) {
                  final sel = _category == c;
                  return ChoiceChip(
                    label: Text(c.label),
                    selected: sel,
                    onSelected: (_) => setState(() => _category = c),
                    selectedColor: c.chipColor(palette),
                  );
                }).toList(),
              ),
              const SizedBox(height: 12),
              SegmentedButton<TaskPriority>(
                segments: TaskPriority.values.map((p) => ButtonSegment(value: p, label: Text(p.label))).toList(),
                selected: {_priority},
                onSelectionChanged: (s) => setState(() => _priority = s.first),
              ),
              SwitchListTile(contentPadding: EdgeInsets.zero, title: const Text('Habit'), value: _isHabit,
                  onChanged: (v) => setState(() => _isHabit = v)),
              SwitchListTile(contentPadding: EdgeInsets.zero, title: const Text('Important'), value: _isImportant,
                  onChanged: (v) => setState(() => _isImportant = v)),
              SwitchListTile(contentPadding: EdgeInsets.zero, title: const Text('Favorite'), value: _isFavorite,
                  onChanged: (v) => setState(() => _isFavorite = v)),
              const SizedBox(height: 16),
              FilledButton(onPressed: _submit, child: Text(widget.isEditing ? 'Save' : 'Add task')),
            ],
          ),
        ),
      ),
    );
  }
}
