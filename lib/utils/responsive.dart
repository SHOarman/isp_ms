import 'package:flutter/material.dart';

/// Responsive breakpoint helpers for desktop, tablet, and mobile layouts.
class Responsive {
  Responsive._();

  static const double mobileMax = 640;
  static const double tabletMax = 1024;
  static const double maxContentWidth = 1180;

  static bool isMobile(BuildContext context) =>
      MediaQuery.sizeOf(context).width < mobileMax;

  static bool isTablet(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return width >= mobileMax && width < tabletMax;
  }

  static bool isDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= tabletMax;

  static double horizontalPadding(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width < mobileMax) return 16;
    if (width < tabletMax) return 28;
    return 40;
  }
}
