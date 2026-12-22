import 'package:flutter/material.dart';

import '../../app/app_scope.dart';
import '../../models/app_enums.dart';
import '../../theme/app_text_styles.dart';

class GardenProgressCard extends StatelessWidget {
  const GardenProgressCard({
    required this.stage,
    required this.progress,
    required this.completions,
    required this.tick,
    super.key,
  });

  final GardenStage stage;
  final double progress;
  final int completions;
  final int tick;

  @override
  Widget build(BuildContext context) {
    final palette = AppScope.paletteOf(context);
    final next = GardenStageX.nextThreshold(stage);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: TweenAnimationBuilder<double>(
        key: ValueKey(tick),
        tween: Tween(begin: 0.96, end: 1),
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeOutBack,
        builder: (_, scale, child) => Transform.scale(scale: scale, child: child),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [palette.accentMint.withValues(alpha: 0.2), palette.surface],
            ),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: palette.accentMint.withValues(alpha: 0.35)),
          ),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: palette.accentMint.withValues(alpha: 0.25),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(stage.icon, color: palette.accentMint, size: 28),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('My Garden', style: AppTextStyles.title(palette)),
                    Text(stage.label, style: TextStyle(color: palette.primary, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: LinearProgressIndicator(
                        value: stage == GardenStage.dreamGarden ? 1 : progress,
                        minHeight: 6,
                        backgroundColor: palette.border.withValues(alpha: 0.3),
                        color: palette.accentMint,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      stage == GardenStage.dreamGarden
                          ? '$completions blooms · Dream Garden!'
                          : '$completions / $next to next stage',
                      style: AppTextStyles.caption(palette),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
