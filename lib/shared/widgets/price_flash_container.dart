import 'package:flutter/material.dart';
import 'package:tradex/app/theme/tradex_colors.dart';
import 'package:tradex/features/market/domain/entities/stock_quote.dart';

/// Subtle, short-lived flash highlight triggered strictly when a stock's tick
/// [sequence] increments with a non-zero price movement.
class PriceFlashContainer extends StatefulWidget {
  const PriceFlashContainer({
    super.key,
    required this.sequence,
    required this.direction,
    required this.child,
    this.borderRadius = const BorderRadius.all(Radius.circular(7)),
    this.padding = const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
  });

  final int sequence;
  final PriceDirection direction;
  final Widget child;
  final BorderRadius borderRadius;
  final EdgeInsets padding;

  @override
  State<PriceFlashContainer> createState() => _PriceFlashContainerState();
}

class _PriceFlashContainerState extends State<PriceFlashContainer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  PriceDirection _flashDirection = PriceDirection.unchanged;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 380),
    );
  }

  @override
  void didUpdateWidget(covariant PriceFlashContainer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.sequence != oldWidget.sequence &&
        widget.direction != PriceDirection.unchanged) {
      _flashDirection = widget.direction;
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = Curves.easeOut.transform(_controller.value);
        final baseColor = switch (_flashDirection) {
          PriceDirection.up => colors.positiveSoft,
          PriceDirection.down => colors.negativeSoft,
          PriceDirection.unchanged => Colors.transparent,
        };
        final flashColor = _controller.isAnimating
            ? Color.lerp(baseColor, Colors.transparent, t) ?? Colors.transparent
            : Colors.transparent;

        return DecoratedBox(
          decoration: BoxDecoration(
            color: flashColor,
            borderRadius: widget.borderRadius,
          ),
          child: Padding(
            padding: widget.padding,
            child: child,
          ),
        );
      },
      child: widget.child,
    );
  }
}
