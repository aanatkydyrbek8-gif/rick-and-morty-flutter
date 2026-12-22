import 'package:flutter/material.dart';

import '../../app/app_scope.dart';
import '../../models/app_enums.dart';
import '../../theme/app_text_styles.dart';

class PetCompanionCard extends StatelessWidget {
  const PetCompanionCard({required this.petMood, required this.tick, super.key});

  final PetMood petMood;
  final int tick;

  @override
  Widget build(BuildContext context) {
    final palette = AppScope.paletteOf(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 350),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: palette.surface,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: palette.accentPink.withValues(alpha: 0.35)),
          boxShadow: [BoxShadow(color: palette.shadow, blurRadius: 12, offset: const Offset(0, 4))],
        ),
        child: Row(
          children: [
            TweenAnimationBuilder<double>(
              key: ValueKey('$petMood-$tick'),
              tween: Tween(begin: 0.9, end: 1),
              duration: const Duration(milliseconds: 500),
              curve: Curves.elasticOut,
              builder: (_, scale, child) => Transform.scale(scale: scale, child: child),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: palette.accentPink.withValues(alpha: 0.2),
                    ),
                    child: Icon(Icons.pets_rounded, size: 32, color: palette.primary),
                  ),
                  if (petMood == PetMood.celebrating || petMood == PetMood.happy)
                    Positioned(
                      top: 0,
                      right: 0,
                      child: Icon(Icons.favorite_rounded, size: 14, color: palette.accentPink),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Bunny Companion', style: AppTextStyles.title(palette)),
                  Text(petMood.message, style: AppTextStyles.body(palette)),
                ],
              ),
            ),
            Icon(petMood.icon, color: palette.accentLavender),
          ],
        ),
      ),
    );
  }
}
