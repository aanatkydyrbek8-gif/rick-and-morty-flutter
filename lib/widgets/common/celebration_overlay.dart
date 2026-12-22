import 'package:flutter/material.dart';

import '../../app/app_scope.dart';
import '../../core/constants/app_constants.dart';

/// Lightweight sparkle overlay for task completion celebrations.
class CelebrationOverlay extends StatefulWidget {
  const CelebrationOverlay({required this.tick, super.key});

  final int tick;

  @override
  State<CelebrationOverlay> createState() => _CelebrationOverlayState();
}

class _CelebrationOverlayState extends State<CelebrationOverlay>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
  }

  @override
  void didUpdateWidget(CelebrationOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.tick != oldWidget.tick && widget.tick > 0) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppScope.paletteOf(context);
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          if (_controller.value == 0) return const SizedBox.shrink();
          return Stack(
            children: List.generate(6, (i) {
              final t = (_controller.value - i * 0.08).clamp(0.0, 1.0);
              return Positioned(
                left: 40.0 + i * 48,
                top: 120 - t * 80,
                child: Opacity(
                  opacity: (1 - t).clamp(0.0, 1.0),
                  child: Transform.scale(
                    scale: 0.6 + t * 0.6,
                    child: Icon(
                      i.isEven ? Icons.favorite_rounded : Icons.auto_awesome,
                      color: i.isEven
                          ? palette.accentPink
                          : palette.accentGold,
                      size: AppConstants.coinRewardPerTask.toDouble(),
                    ),
                  ),
                ),
              );
            }),
          );
        },
      ),
    );
  }
}

class CoinBadge extends StatelessWidget {
  const CoinBadge({required this.coins, super.key});

  final int coins;

  @override
  Widget build(BuildContext context) {
    final palette = AppScope.paletteOf(context);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: palette.accentPink.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: palette.accentPink.withValues(alpha: 0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.monetization_on_rounded, size: 16, color: palette.primary),
          const SizedBox(width: 6),
          Text(
            '$coins',
            style: TextStyle(
              fontWeight: FontWeight.w700,
              color: palette.textPrimary,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}

class StreakCard extends StatelessWidget {
  const StreakCard({required this.streak, super.key});

  final int streak;

  @override
  Widget build(BuildContext context) {
    final palette = AppScope.paletteOf(context);
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.95, end: 1),
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeOutBack,
      builder: (context, scale, child) => Transform.scale(scale: scale, child: child),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              palette.accentGold.withValues(alpha: 0.25),
              palette.accentPeach.withValues(alpha: 0.15),
            ],
          ),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: palette.accentGold.withValues(alpha: 0.35)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.local_fire_department_rounded, color: palette.accentGold, size: 20),
            const SizedBox(width: 8),
            Text(
              '$streak Day Streak',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: palette.textPrimary,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
