import 'package:flutter/material.dart';

/// Subtle, offline-safe geometric lattice inspired by traditional textiles,
/// stone carvings, and brass surveying instruments.
class HeritagePatternOverlay extends StatelessWidget {
  const HeritagePatternOverlay({
    super.key,
    required this.child,
    this.color = Colors.white,
    this.opacity = 0.08,
  });

  final Widget child;
  final Color color;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _HeritageLatticePainter(
        color: color.withValues(alpha: opacity),
      ),
      child: child,
    );
  }
}

class _HeritageLatticePainter extends CustomPainter {
  const _HeritageLatticePainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1;

    // Subtle concentric compass arcs tucked into the top-right corner.
    final center = Offset(size.width * 0.92, size.height * 0.14);
    for (final radius in [44.0, 74.0, 108.0, 146.0]) {
      canvas.drawCircle(center, radius, stroke);
    }

    // Small diamond motif accent echoing carved border bands.
    const step = 28.0;
    final startX = size.width * 0.56;
    for (var x = startX; x < size.width + step; x += step) {
      final diamond = Path()
        ..moveTo(x, size.height - 26)
        ..lineTo(x + 7, size.height - 19)
        ..lineTo(x, size.height - 12)
        ..lineTo(x - 7, size.height - 19)
        ..close();
      canvas.drawPath(diamond, stroke);
    }
  }

  @override
  bool shouldRepaint(covariant _HeritageLatticePainter oldDelegate) {
    return oldDelegate.color != color;
  }
}
