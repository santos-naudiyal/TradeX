import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:tradex/app/theme/tradex_colors.dart';

/// Lightweight live micro-sparkline powered by [CustomPainter].
///
/// Maintains a fixed-length ring buffer of recent tick prices per row without
/// introducing allocations in the market data service or widget tree rebuilds
/// for untouched stocks.
class LiveSparkline extends StatefulWidget {
  const LiveSparkline({
    super.key,
    required this.symbol,
    required this.openPricePaise,
    required this.ltpPaise,
    required this.sequence,
    required this.isPositive,
    required this.isNeutral,
    this.width = 54,
    this.height = 24,
  });

  final String symbol;
  final int openPricePaise;
  final int ltpPaise;
  final int sequence;
  final bool isPositive;
  final bool isNeutral;
  final double width;
  final double height;

  @override
  State<LiveSparkline> createState() => _LiveSparklineState();
}

class _LiveSparklineState extends State<LiveSparkline> {
  static const int _maxPoints = 18;
  final List<int> _history = [];
  int _lastSequence = -1;

  @override
  void initState() {
    super.initState();
    _seedInitialHistory();
  }

  void _seedInitialHistory() {
    _history.clear();
    // Create a subtle 6-point opening anchor ending at the current LTP.
    final seed = widget.symbol.hashCode;
    final open = widget.openPricePaise;
    for (var i = 0; i < 5; i++) {
      final wave = ((seed >> (i * 2)) & 3) - 1; // -1..+2 ticks
      _history.add(open + wave * 5);
    }
    _history.add(widget.ltpPaise);
    _lastSequence = widget.sequence;
  }

  @override
  void didUpdateWidget(covariant LiveSparkline oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.symbol != widget.symbol) {
      _seedInitialHistory();
      return;
    }
    if (widget.sequence != _lastSequence) {
      _lastSequence = widget.sequence;
      _history.add(widget.ltpPaise);
      if (_history.length > _maxPoints) {
        _history.removeAt(0);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final lineColor = widget.isNeutral
        ? colors.textSecondary
        : widget.isPositive
        ? colors.positive
        : colors.negative;

    return RepaintBoundary(
      child: SizedBox(
        width: widget.width,
        height: widget.height,
        child: CustomPaint(
          painter: _SparklinePainter(
            points: List<int>.unmodifiable(_history),
            color: lineColor,
          ),
        ),
      ),
    );
  }
}

class _SparklinePainter extends CustomPainter {
  _SparklinePainter({
    required this.points,
    required this.color,
  });

  final List<int> points;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    if (points.length < 2) return;

    var minVal = points.first;
    var maxVal = points.first;
    for (final p in points) {
      if (p < minVal) minVal = p;
      if (p > maxVal) maxVal = p;
    }

    final span = math.max(10, maxVal - minVal);
    final padY = 2.5;
    final usableH = size.height - padY * 2;
    final stepX = size.width / (points.length - 1);

    final path = Path();
    final fillPath = Path();

    Offset pointAt(int i) {
      final x = i * stepX;
      final normalized = (points[i] - minVal) / span;
      final y = size.height - padY - (normalized * usableH);
      return Offset(x, y);
    }

    final first = pointAt(0);
    path.moveTo(first.dx, first.dy);
    fillPath.moveTo(first.dx, size.height);
    fillPath.lineTo(first.dx, first.dy);

    for (var i = 1; i < points.length; i++) {
      final prev = pointAt(i - 1);
      final curr = pointAt(i);
      final midX = (prev.dx + curr.dx) / 2;
      path.cubicTo(midX, prev.dy, midX, curr.dy, curr.dx, curr.dy);
      fillPath.cubicTo(midX, prev.dy, midX, curr.dy, curr.dx, curr.dy);
    }

    final last = pointAt(points.length - 1);
    fillPath.lineTo(last.dx, size.height);
    fillPath.close();

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          color.withValues(alpha: 0.20),
          color.withValues(alpha: 0.0),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    final strokePaint = Paint()
      ..color = color
      ..strokeWidth = 1.65
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    canvas.drawPath(fillPath, fillPaint);
    canvas.drawPath(path, strokePaint);

    // Subtle terminal dot at latest tick
    canvas.drawCircle(last, 2.1, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant _SparklinePainter oldDelegate) {
    return oldDelegate.color != color || oldDelegate.points != points;
  }
}
