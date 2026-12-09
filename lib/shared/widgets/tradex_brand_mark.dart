import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Resolution-independent vector brand mark for TradeX.
///
/// Combines architectural market volume pillars, a crisp platinum diagonal,
/// and an ascending emerald execution vector forming the TradeX "X" monogram.
class TradeXBrandMark extends StatelessWidget {
  const TradeXBrandMark({
    super.key,
    this.size = 88,
    this.showTile = true,
    this.sweepProgress = 1.0,
    this.glowIntensity = 1.0,
  });

  final double size;
  final bool showTile;
  final double sweepProgress;
  final double glowIntensity;

  @override
  Widget build(BuildContext context) {
    final mark = CustomPaint(
      size: Size.square(size),
      painter: _TradeXBrandMarkPainter(
        sweepProgress: sweepProgress.clamp(0.0, 1.0),
        glowIntensity: glowIntensity.clamp(0.0, 1.5),
      ),
    );

    if (!showTile) return mark;

    final radius = size * 0.24;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF080D17),
            Color(0xFF0B1521),
            Color(0xFF0D2C26),
          ],
        ),
        border: Border.all(
          color: const Color(0xFF10B981).withValues(alpha: 0.34),
          width: math.max(1.0, size * 0.014),
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF10B981).withValues(alpha: 0.24 * glowIntensity),
            blurRadius: size * 0.36,
            spreadRadius: size * 0.02,
            offset: Offset(0, size * 0.06),
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.45),
            blurRadius: size * 0.24,
            offset: Offset(0, size * 0.12),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Padding(
          padding: EdgeInsets.all(size * 0.16),
          child: CustomPaint(
            painter: _TradeXBrandMarkPainter(
              sweepProgress: sweepProgress.clamp(0.0, 1.0),
              glowIntensity: glowIntensity.clamp(0.0, 1.5),
            ),
          ),
        ),
      ),
    );
  }
}

class _TradeXBrandMarkPainter extends CustomPainter {
  const _TradeXBrandMarkPainter({
    required this.sweepProgress,
    required this.glowIntensity,
  });

  final double sweepProgress;
  final double glowIntensity;

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final u = size.shortestSide * 0.42;

    Offset pt(double nx, double ny) => Offset(cx + nx * u, cy + ny * u);

    // Subtle precision halo
    final ringPaint = Paint()
      ..color = const Color(0xFF10B981).withValues(alpha: 0.16 * glowIntensity)
      ..style = PaintingStyle.stroke
      ..strokeWidth = math.max(1.0, u * 0.028);
    canvas.drawCircle(Offset(cx, cy), u * 1.12, ringPaint);

    // 1. Architectural market depth bars along the lower baseline
    final barWidth = u * 0.14;
    final bars = [
      (x: -0.92, top: 0.36, bottom: 0.96, color: const Color(0xFF94A3B8).withValues(alpha: 0.20)),
      (x: -0.62, top: 0.10, bottom: 0.96, color: const Color(0xFF94A3B8).withValues(alpha: 0.28)),
      (x: 0.62, top: 0.22, bottom: 0.96, color: const Color(0xFF10B981).withValues(alpha: 0.25)),
      (x: 0.92, top: -0.14, bottom: 0.96, color: const Color(0xFF10B981).withValues(alpha: 0.34)),
    ];

    for (final bar in bars) {
      final top = pt(bar.x, bar.top);
      final bottom = pt(bar.x, bar.bottom);
      final rect = RRect.fromLTRBR(
        top.dx - barWidth / 2,
        top.dy,
        top.dx + barWidth / 2,
        bottom.dy,
        Radius.circular(barWidth * 0.35),
      );
      canvas.drawRRect(rect, Paint()..color = bar.color);
    }

    // 2. Descending platinum-white blade with true transparent cutout at crossing
    final layerBounds = Offset.zero & size;
    canvas.saveLayer(layerBounds, Paint());
    canvas.drawLine(
      pt(-0.78, -0.78),
      pt(0.76, 0.78),
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFFFFFF), Color(0xFFE2E8F0)],
        ).createShader(Rect.fromCircle(center: Offset(cx, cy), radius: u))
        ..strokeWidth = u * 0.28
        ..strokeCap = StrokeCap.round,
    );

    if (sweepProgress > 0.01) {
      final cutEnd = Offset.lerp(pt(-0.88, 0.88), pt(0.74, -0.74), sweepProgress)!;
      canvas.drawLine(
        pt(-0.88, 0.88),
        cutEnd,
        Paint()
          ..blendMode = BlendMode.clear
          ..strokeWidth = u * 0.43
          ..strokeCap = StrokeCap.round,
      );
    }
    canvas.restore();

    if (sweepProgress <= 0.01) return;

    // 3. Ascending precision emerald execution vector
    final origin = pt(-0.80, 0.80);
    final shaftEnd = pt(0.56, -0.56);
    final currentShaftTip = Offset.lerp(
      origin,
      shaftEnd,
      (sweepProgress / 0.82).clamp(0.0, 1.0),
    )!;

    if (glowIntensity > 0) {
      canvas.drawLine(
        origin,
        currentShaftTip,
        Paint()
          ..color = const Color(0xFF10B981).withValues(alpha: 0.38 * glowIntensity)
          ..strokeWidth = u * 0.42
          ..strokeCap = StrokeCap.round
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, u * 0.16),
      );
    }

    canvas.drawLine(
      origin,
      currentShaftTip,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.bottomLeft,
          end: Alignment.topRight,
          colors: [Color(0xFF059669), Color(0xFF10B981), Color(0xFF34D399)],
        ).createShader(Rect.fromCircle(center: Offset(cx, cy), radius: u))
        ..strokeWidth = u * 0.27
        ..strokeCap = StrokeCap.round,
    );

    // 4. Precision geometric arrowhead
    if (sweepProgress > 0.72) {
      final headT = ((sweepProgress - 0.72) / 0.28).clamp(0.0, 1.0);
      final tip = Offset.lerp(pt(0.49, -0.49), pt(0.92, -0.92), headT)!;
      final leftWing = Offset.lerp(pt(0.49, -0.49), pt(0.24, -0.84), headT)!;
      final rightWing = Offset.lerp(pt(0.49, -0.49), pt(0.84, -0.24), headT)!;

      final arrowPath = Path()
        ..moveTo(tip.dx, tip.dy)
        ..lineTo(leftWing.dx, leftWing.dy)
        ..lineTo(pt(0.49, -0.49).dx, pt(0.49, -0.49).dy)
        ..lineTo(rightWing.dx, rightWing.dy)
        ..close();

      canvas.drawPath(
        arrowPath,
        Paint()
          ..shader = const LinearGradient(
            begin: Alignment.bottomLeft,
            end: Alignment.topRight,
            colors: [Color(0xFF10B981), Color(0xFF6EE7B7)],
          ).createShader(Rect.fromCircle(center: Offset(cx, cy), radius: u)),
      );
    }

    // 5. Live-pulse origin anchor dot
    canvas.drawCircle(
      origin,
      u * 0.085,
      Paint()..color = const Color(0xFFD1FAE5),
    );
  }

  @override
  bool shouldRepaint(covariant _TradeXBrandMarkPainter oldDelegate) {
    return oldDelegate.sweepProgress != sweepProgress ||
        oldDelegate.glowIntensity != glowIntensity;
  }
}
