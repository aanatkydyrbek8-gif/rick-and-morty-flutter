import 'package:flutter/material.dart';

import '../../app/app_scope.dart';
import '../../state/app_controller.dart';
import '../../theme/app_colors.dart';

extension PlannerContext on BuildContext {
  AppController get app => AppScope.of(this);

  AppPalette get palette => app.palette;

  ThemeData get plannerTheme => Theme.of(this);

  void showCuteSnack(String message) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(Icons.favorite_rounded, color: palette.accentPink, size: 18),
            const SizedBox(width: 10),
            Expanded(child: Text(message)),
          ],
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
