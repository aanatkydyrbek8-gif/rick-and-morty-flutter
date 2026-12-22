import 'package:flutter/material.dart';

import '../../app/app_scope.dart';
import '../../core/constants/app_constants.dart';
import '../../core/extensions/context_extensions.dart';
import '../../models/app_enums.dart';
import '../../widgets/common/responsive_shell.dart';

class FocusScreen extends StatelessWidget {
  const FocusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app = context.app;
    final focus = app.focus;
    final palette = AppScope.paletteOf(context);
    final gradient = focus.mode.gradient(palette);

    return SafeArea(
      child: ResponsiveShell(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 400),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: gradient,
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Text('Focus Mode', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: palette.textPrimary)),
                const SizedBox(height: 8),
                Text('${focus.totalFocusSeconds ~/ 60} min focused total',
                    style: TextStyle(color: palette.textSecondary)),
                const SizedBox(height: 24),
                Wrap(
                  spacing: 8,
                  children: FocusMode.values.map((m) {
                    final sel = focus.mode == m;
                    return ChoiceChip(
                      label: Text(m.label),
                      selected: sel,
                      onSelected: (_) => focus.setMode(m),
                    );
                  }).toList(),
                ),
                const Spacer(),
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0.95, end: 1),
                  duration: const Duration(milliseconds: 600),
                  curve: Curves.easeOutBack,
                  builder: (_, scale, child) => Transform.scale(scale: scale, child: child),
                  child: Container(
                    width: 220,
                    height: 220,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: palette.surface.withValues(alpha: 0.85),
                      boxShadow: [BoxShadow(color: palette.shadow, blurRadius: 24, offset: const Offset(0, 8))],
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      focus.formattedTime,
                      style: TextStyle(fontSize: 42, fontWeight: FontWeight.w300, color: palette.textPrimary),
                    ),
                  ),
                ),
                const Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    FilledButton.icon(
                      onPressed: focus.isRunning ? focus.pause : focus.start,
                      icon: Icon(focus.isRunning ? Icons.pause_rounded : Icons.play_arrow_rounded),
                      label: Text(focus.isRunning ? 'Pause' : 'Start'),
                    ),
                    const SizedBox(width: 12),
                    OutlinedButton(onPressed: focus.reset, child: const Text('Reset')),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  '${AppConstants.defaultFocusMinutes} min cozy session',
                  style: TextStyle(fontSize: 13, color: palette.textSecondary),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
