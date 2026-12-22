import 'package:flutter/material.dart';

import '../constants/app_constants.dart';

class Responsive {
  Responsive._();

  static bool isTablet(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= 600;

  static bool isCompact(BuildContext context) =>
      MediaQuery.sizeOf(context).width < 360;

  static double horizontalPadding(BuildContext context) {
    if (isTablet(context)) return 28;
    if (isCompact(context)) return 16;
    return AppConstants.horizontalPadding;
  }

  static EdgeInsets screenPadding(BuildContext context) {
    final h = horizontalPadding(context);
    return EdgeInsets.symmetric(horizontal: h);
  }
}
