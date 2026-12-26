import 'package:flutter/material.dart';

/// Shared breakpoints and content framing helpers so Measora stays readable
/// and balanced across phones, tablets, and desktop/web viewports.
class ResponsiveLayout {
  static const double tabletBreakpoint = 720;
  static const double desktopBreakpoint = 1040;

  static bool isWide(BuildContext context) {
    return MediaQuery.sizeOf(context).width >= tabletBreakpoint;
  }

  static int browseGridColumns(double width) {
    if (width >= 900) return 4;
    if (width >= 600) return 4;
    return 2;
  }

  static double browseGridAspectRatio(double width) {
    if (width >= 900) return 1.35;
    if (width >= 600) return 1.15;
    return 1.45;
  }
}

/// Centers its child horizontally with a maximum readable width on larger screens.
class ResponsiveContentFrame extends StatelessWidget {
  const ResponsiveContentFrame({
    super.key,
    required this.child,
    this.maxWidth = 860,
  });

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}
