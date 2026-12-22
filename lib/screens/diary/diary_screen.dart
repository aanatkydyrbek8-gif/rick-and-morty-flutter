import 'package:flutter/material.dart';

import '../../app/app_scope.dart';
import '../../core/extensions/context_extensions.dart';
import '../../core/utils/date_utils.dart';
import '../../widgets/common/responsive_shell.dart';

class DiaryScreen extends StatefulWidget {
  const DiaryScreen({super.key});

  @override
  State<DiaryScreen> createState() => _DiaryScreenState();
}

class _DiaryScreenState extends State<DiaryScreen> {
  late final TextEditingController _controller;
  bool _loaded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_loaded) {
      final entry = context.app.diaryForDate(PlannerDateUtils.today());
      _controller = TextEditingController(text: entry?.text ?? '');
      _loaded = true;
    }
  }

  @override
  void dispose() {
    if (_loaded) _controller.dispose();
    super.dispose();
  }

  void _save() {
    context.app.saveDiary(PlannerDateUtils.today(), _controller.text);
    context.showCuteSnack('Diary saved softly.');
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppScope.paletteOf(context);
    return SafeArea(
      child: ResponsiveShell(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('How was your day?', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: palette.textPrimary)),
              const SizedBox(height: 8),
              Text('Write a gentle note for today.', style: TextStyle(color: palette.textSecondary)),
              const SizedBox(height: 20),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: palette.surface,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: palette.border.withValues(alpha: 0.45)),
                    boxShadow: [BoxShadow(color: palette.shadow, blurRadius: 12, offset: const Offset(0, 4))],
                  ),
                  child: TextField(
                    controller: _controller,
                    maxLines: null,
                    expands: true,
                    textAlignVertical: TextAlignVertical.top,
                    decoration: const InputDecoration(
                      hintText: 'Today felt like…',
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(onPressed: _save, icon: const Icon(Icons.bookmark_rounded), label: const Text('Save diary')),
            ],
          ),
        ),
      ),
    );
  }
}
