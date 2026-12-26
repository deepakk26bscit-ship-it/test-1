import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../models/measurement_system.dart';

/// Clean, offline-safe vector illustration card tailored to each measurement's
/// category so learners can grasp the physical idea at a glance.
class MeasurementIllustrationCard extends StatelessWidget {
  const MeasurementIllustrationCard({
    super.key,
    required this.unit,
    required this.accentColor,
  });

  final MeasurementUnit unit;
  final Color accentColor;

  String get _caption {
    return switch (unit.category) {
      'Length' =>
        'Linear span and subdivisions shown relative to a traditional measuring rod.',
      'Weight' =>
        'Traditional balance-beam comparison using calibrated counterweights.',
      'Volume' =>
        'Standard vessel capacity with level fill markings for dry or liquid goods.',
      'Time' =>
        'Cyclic dial dividing the day or night into equal traditional intervals.',
      'Area' =>
        'Two-dimensional footprint illustrating the unit’s length-by-width grid.',
      'Navigation' =>
        'Sounding depth and horizon line markers used for coastal and ocean travel.',
      _ => 'Visual schematic of how this traditional measure is structured.',
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final canvasBg = isDark
        ? accentColor.withValues(alpha: 0.10)
        : accentColor.withValues(alpha: 0.06);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: accentColor.withValues(alpha: 0.13),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.draw_outlined,
                    size: 19,
                    color: accentColor,
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  'Visual Guide',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: accentColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    unit.metricEquivalent,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: accentColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Semantics(
              label: '${unit.category} diagram for ${unit.name}. $_caption',
              image: true,
              child: Container(
                width: double.infinity,
                height: 156,
                decoration: BoxDecoration(
                  color: canvasBg,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: accentColor.withValues(alpha: 0.2),
                  ),
                ),
                child: CustomPaint(
                  painter: _MeasurementDiagramPainter(
                    category: unit.category,
                    accentColor: accentColor,
                    inkColor: theme.colorScheme.onSurface,
                    mutedColor: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              _caption,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MeasurementDiagramPainter extends CustomPainter {
  const _MeasurementDiagramPainter({
    required this.category,
    required this.accentColor,
    required this.inkColor,
    required this.mutedColor,
  });

  final String category;
  final Color accentColor;
  final Color inkColor;
  final Color mutedColor;

  @override
  void paint(Canvas canvas, Size size) {
    switch (category) {
      case 'Length':
        _drawLengthDiagram(canvas, size);
      case 'Weight':
        _drawWeightDiagram(canvas, size);
      case 'Volume':
        _drawVolumeDiagram(canvas, size);
      case 'Time':
        _drawTimeDiagram(canvas, size);
      case 'Area':
        _drawAreaDiagram(canvas, size);
      case 'Navigation':
        _drawNavigationDiagram(canvas, size);
      default:
        _drawLengthDiagram(canvas, size);
    }
  }

  void _drawLengthDiagram(Canvas canvas, Size size) {
    final left = size.width * 0.12;
    final right = size.width * 0.88;
    final barTop = size.height * 0.50;
    final barHeight = 28.0;

    final fillPaint = Paint()..color = accentColor.withValues(alpha: 0.20);
    final strokePaint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    final rect = RRect.fromRectAndRadius(
      Rect.fromLTRB(left, barTop, right, barTop + barHeight),
      const Radius.circular(8),
    );
    canvas.drawRRect(rect, fillPaint);
    canvas.drawRRect(rect, strokePaint);

    // Ruler subdivisions.
    const ticks = 12;
    final span = right - left;
    for (var i = 1; i < ticks; i++) {
      final x = left + (span * i / ticks);
      final isMajor = i % 3 == 0;
      canvas.drawLine(
        Offset(x, barTop),
        Offset(x, barTop + (isMajor ? 16 : 9)),
        Paint()
          ..color = accentColor.withValues(alpha: isMajor ? 0.9 : 0.5)
          ..strokeWidth = isMajor ? 1.8 : 1.2,
      );
    }

    // Span arrow above bar.
    final arrowY = barTop - 22;
    final arrowPaint = Paint()
      ..color = inkColor.withValues(alpha: 0.72)
      ..strokeWidth = 1.8;
    canvas.drawLine(Offset(left, arrowY), Offset(right, arrowY), arrowPaint);
    canvas.drawLine(
      Offset(left, arrowY - 7),
      Offset(left, arrowY + 7),
      arrowPaint,
    );
    canvas.drawLine(
      Offset(right, arrowY - 7),
      Offset(right, arrowY + 7),
      arrowPaint,
    );

    // Decorative arrow tips.
    final tipLeft = Path()
      ..moveTo(left + 9, arrowY - 4.5)
      ..lineTo(left, arrowY)
      ..lineTo(left + 9, arrowY + 4.5);
    final tipRight = Path()
      ..moveTo(right - 9, arrowY - 4.5)
      ..lineTo(right, arrowY)
      ..lineTo(right - 9, arrowY + 4.5);
    canvas.drawPath(tipLeft, arrowPaint..style = PaintingStyle.stroke);
    canvas.drawPath(tipRight, arrowPaint);

    // Gentle span arc representing human proportion.
    final arcPaint = Paint()
      ..color = accentColor.withValues(alpha: 0.35)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;
    final arcPath = Path()
      ..moveTo(left, arrowY - 4)
      ..quadraticBezierTo(size.width / 2, arrowY - 30, right, arrowY - 4);
    canvas.drawPath(arcPath, arcPaint);
  }

  void _drawWeightDiagram(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final baseY = size.height * 0.82;
    final topY = size.height * 0.24;
    final beamSpan = math.min(size.width * 0.32, 110.0);

    final stroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round;

    final fill = Paint()..color = accentColor.withValues(alpha: 0.22);

    // Pedestal base and center pillar.
    canvas.drawLine(
      Offset(cx - 38, baseY),
      Offset(cx + 38, baseY),
      stroke,
    );
    canvas.drawLine(Offset(cx, baseY), Offset(cx, topY), stroke);
    canvas.drawCircle(Offset(cx, topY), 5, Paint()..color = accentColor);

    // Horizontal beam.
    final leftX = cx - beamSpan;
    final rightX = cx + beamSpan;
    canvas.drawLine(Offset(leftX, topY + 6), Offset(rightX, topY + 6), stroke);

    // Hanging chains & pans.
    for (final px in [leftX, rightX]) {
      final panY = size.height * 0.60;
      final chainPaint = Paint()
        ..color = mutedColor.withValues(alpha: 0.7)
        ..strokeWidth = 1.4;
      canvas.drawLine(Offset(px, topY + 6), Offset(px - 22, panY), chainPaint);
      canvas.drawLine(Offset(px, topY + 6), Offset(px + 22, panY), chainPaint);

      final panPath = Path()
        ..moveTo(px - 26, panY)
        ..quadraticBezierTo(px, panY + 18, px + 26, panY)
        ..close();
      canvas.drawPath(panPath, fill);
      canvas.drawPath(panPath, stroke);
    }

    // Small counterweight block on the left pan and seed/sphere on the right.
    final block = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(leftX, size.height * 0.53),
        width: 22,
        height: 18,
      ),
      const Radius.circular(4),
    );
    canvas.drawRRect(block, Paint()..color = accentColor.withValues(alpha: 0.85));
    canvas.drawCircle(
      Offset(rightX, size.height * 0.54),
      9,
      Paint()..color = inkColor.withValues(alpha: 0.65),
    );
  }

  void _drawVolumeDiagram(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final width = 96.0;
    final top = size.height * 0.22;
    final bottom = size.height * 0.80;
    final fillTop = size.height * 0.44;

    final vesselRect = RRect.fromRectAndRadius(
      Rect.fromLTRB(cx - width / 2, top, cx + width / 2, bottom),
      const Radius.circular(14),
    );
    final fillRect = RRect.fromRectAndCorners(
      Rect.fromLTRB(cx - width / 2 + 2, fillTop, cx + width / 2 - 2, bottom - 2),
      bottomLeft: const Radius.circular(12),
      bottomRight: const Radius.circular(12),
    );

    canvas.drawRRect(fillRect, Paint()..color = accentColor.withValues(alpha: 0.26));
    canvas.drawRRect(
      vesselRect,
      Paint()
        ..color = accentColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4,
    );

    // Top rim ellipse hint.
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cx, fillTop),
        width: width - 4,
        height: 12,
      ),
      Paint()..color = accentColor.withValues(alpha: 0.35),
    );

    // Graduated side marks.
    final markPaint = Paint()
      ..color = inkColor.withValues(alpha: 0.55)
      ..strokeWidth = 1.6;
    for (var i = 1; i <= 4; i++) {
      final y = bottom - (bottom - top) * (i / 5);
      final len = i == 3 ? 22.0 : 12.0;
      canvas.drawLine(
        Offset(cx - width / 2 + 8, y),
        Offset(cx - width / 2 + 8 + len, y),
        markPaint,
      );
    }
  }

  void _drawTimeDiagram(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.52);
    final radius = math.min(size.width, size.height) * 0.36;

    // Outer dial ring.
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = accentColor.withValues(alpha: 0.14)
        ..style = PaintingStyle.fill,
    );
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = accentColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2,
    );

    // Highlighted wedge representing one traditional time unit.
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius - 2),
      -math.pi / 2,
      math.pi / 3,
      true,
      Paint()..color = accentColor.withValues(alpha: 0.34),
    );

    // 12 radial division ticks.
    for (var i = 0; i < 12; i++) {
      final angle = (math.pi * 2 * i / 12) - math.pi / 2;
      final inner = i % 3 == 0 ? radius - 12 : radius - 7;
      canvas.drawLine(
        Offset(
          center.dx + math.cos(angle) * inner,
          center.dy + math.sin(angle) * inner,
        ),
        Offset(
          center.dx + math.cos(angle) * radius,
          center.dy + math.sin(angle) * radius,
        ),
        Paint()
          ..color = accentColor
          ..strokeWidth = i % 3 == 0 ? 2.0 : 1.2,
      );
    }

    // Dial hands.
    canvas.drawLine(
      center,
      Offset(center.dx, center.dy - radius * 0.65),
      Paint()
        ..color = inkColor
        ..strokeWidth = 2.2
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawLine(
      center,
      Offset(center.dx + radius * 0.5, center.dy - radius * 0.28),
      Paint()
        ..color = accentColor
        ..strokeWidth = 2.4
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawCircle(center, 4, Paint()..color = inkColor);
  }

  void _drawAreaDiagram(Canvas canvas, Size size) {
    final rectWidth = math.min(size.width * 0.54, 180.0);
    final rectHeight = size.height * 0.56;
    final left = (size.width - rectWidth) / 2;
    final top = (size.height - rectHeight) / 2 + 4;
    final rect = Rect.fromLTWH(left, top, rectWidth, rectHeight);

    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(8)),
      Paint()..color = accentColor.withValues(alpha: 0.18),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(8)),
      Paint()
        ..color = accentColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2,
    );

    // Internal modular grid (evoking tatami mats / farm strips).
    final gridPaint = Paint()
      ..color = accentColor.withValues(alpha: 0.55)
      ..strokeWidth = 1.4;
    canvas.drawLine(
      Offset(left + rectWidth / 2, top),
      Offset(left + rectWidth / 2, top + rectHeight),
      gridPaint,
    );
    for (var i = 1; i < 3; i++) {
      final y = top + rectHeight * (i / 3);
      canvas.drawLine(Offset(left, y), Offset(left + rectWidth, y), gridPaint);
    }

    // Top and side dimension ticks.
    final dimPaint = Paint()
      ..color = inkColor.withValues(alpha: 0.6)
      ..strokeWidth = 1.4;
    canvas.drawLine(Offset(left, top - 12), Offset(left + rectWidth, top - 12), dimPaint);
    canvas.drawLine(Offset(left - 12, top), Offset(left - 12, top + rectHeight), dimPaint);
  }

  void _drawNavigationDiagram(Canvas canvas, Size size) {
    final waveY = size.height * 0.34;
    final wavePaint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2;

    // Gentle stylized water wave.
    final wave = Path()..moveTo(size.width * 0.10, waveY);
    for (var x = size.width * 0.10; x < size.width * 0.90; x += 28) {
      wave.quadraticBezierTo(x + 7, waveY - 7, x + 14, waveY);
      wave.quadraticBezierTo(x + 21, waveY + 7, x + 28, waveY);
    }
    canvas.drawPath(wave, wavePaint);

    // Weighted sounding line with fathom knot markers.
    final lineX = size.width * 0.38;
    final lineBottom = size.height * 0.80;
    canvas.drawLine(
      Offset(lineX, waveY - 16),
      Offset(lineX, lineBottom),
      Paint()
        ..color = inkColor.withValues(alpha: 0.72)
        ..strokeWidth = 1.8,
    );
    for (var i = 1; i <= 3; i++) {
      final y = waveY + (lineBottom - waveY) * (i / 4);
      canvas.drawCircle(Offset(lineX, y), 4, Paint()..color = accentColor);
    }
    canvas.drawCircle(Offset(lineX, lineBottom), 7, Paint()..color = inkColor);

    // Subtle compass rose on the right side.
    final roseCenter = Offset(size.width * 0.70, size.height * 0.62);
    final roseR = 26.0;
    canvas.drawCircle(
      roseCenter,
      roseR,
      Paint()
        ..color = accentColor.withValues(alpha: 0.45)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4,
    );
    canvas.drawLine(
      Offset(roseCenter.dx, roseCenter.dy - roseR - 5),
      Offset(roseCenter.dx, roseCenter.dy + roseR + 5),
      Paint()
        ..color = accentColor
        ..strokeWidth = 1.6,
    );
    canvas.drawLine(
      Offset(roseCenter.dx - roseR - 5, roseCenter.dy),
      Offset(roseCenter.dx + roseR + 5, roseCenter.dy),
      Paint()
        ..color = accentColor
        ..strokeWidth = 1.6,
    );
  }

  @override
  bool shouldRepaint(covariant _MeasurementDiagramPainter oldDelegate) {
    return oldDelegate.category != category ||
        oldDelegate.accentColor != accentColor ||
        oldDelegate.inkColor != inkColor;
  }
}
