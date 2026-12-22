import 'package:flutter/material.dart';

import '../../state/app_controller.dart';
import '../../theme/app_colors.dart';

/// Exposes [AppController] to the widget tree.
class AppScope extends InheritedNotifier<AppController> {
  const AppScope({
    required AppController controller,
    required super.child,
    super.key,
  }) : super(notifier: controller);

  static AppController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppScope>();
    assert(scope != null, 'AppScope not found');
    return scope!.notifier!;
  }

  static AppPalette paletteOf(BuildContext context) => of(context).palette;
}
