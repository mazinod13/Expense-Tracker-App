import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme.dart';

class DonutSlice {
  final String label;
  final double value;
  final Color color;
  const DonutSlice(this.label, this.value, this.color);
}

/// A multi-colored donut chart, custom-painted so no charting package is needed.
class CategoryDonut extends StatelessWidget {
  final List<DonutSlice> slices;
  final double size;
  final Widget? center;

  const CategoryDonut({
    super.key,
    required this.slices,
    this.size = 200,
    this.center,
  });

  @override
  Widget build(BuildContext context) {
    final total = slices.fold<double>(0, (s, e) => s + e.value);
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _DonutPainter(slices, total),
        child: Center(child: center),
      ),
    );
  }
}

class _DonutPainter extends CustomPainter {
  final List<DonutSlice> slices;
  final double total;

  _DonutPainter(this.slices, this.total);

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = size.width * 0.18;
    final rect = Rect.fromLTWH(
      stroke / 2,
      stroke / 2,
      size.width - stroke,
      size.height - stroke,
    );

    if (total <= 0) {
      final empty = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..color = MonetraColors.surfaceAlt;
      canvas.drawArc(rect, 0, 2 * math.pi, false, empty);
      return;
    }

    var start = -math.pi / 2; // begin at the top
    for (final slice in slices) {
      final sweep = (slice.value / total) * 2 * math.pi;
      final paint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..strokeCap = StrokeCap.butt
        ..color = slice.color;
      canvas.drawArc(rect, start, sweep, false, paint);
      start += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant _DonutPainter old) =>
      old.slices != slices || old.total != total;
}
