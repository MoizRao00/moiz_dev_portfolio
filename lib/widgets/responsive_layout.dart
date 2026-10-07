import 'package:flutter/material.dart';

/// 📱💻 A reusable widget for handling different screen sizes.
/// You can wrap any section with this widget to make it adaptive.
class ResponsiveLayout extends StatelessWidget {
  final Widget mobile;
  final Widget tablet;
  final Widget desktop;

  const ResponsiveLayout({
    super.key,
    required this.mobile,
    required this.tablet,
    required this.desktop,
  });

  // 📏 Screen breakpoints
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 600;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= 600 &&
          MediaQuery.of(context).size.width < 1100;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1100;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    if (width >= 1100) {
      // 🖥️ Desktop
      return desktop;
    } else if (width >= 600) {
      // 💻 Tablet
      return tablet;
    } else {
      // 📱 Mobile
      return mobile;
    }
  }
}
