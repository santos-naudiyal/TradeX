import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tradex/app/theme/tradex_typography.dart';
import 'package:tradex/core/constants/app_constants.dart';
import 'package:tradex/shared/widgets/tradex_brand_mark.dart';

/// Branded institutional launch splash screen for TradeX.
///
/// Shares the exact obsidian-emerald color space of the native launch screens
/// so cold start into the animated Flutter experience is completely seamless.
class SplashPage extends StatefulWidget {
  const SplashPage({
    super.key,
    required this.onCompleted,
    this.duration = const Duration(milliseconds: 1450),
  });

  final VoidCallback onCompleted;
  final Duration duration;

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _markOpacity;
  late final Animation<double> _markScale;
  late final Animation<double> _vectorSweep;
  late final Animation<double> _textOpacity;
  late final Animation<Offset> _textSlide;
  late final Animation<double> _footerOpacity;
  late final Animation<double> _progressSweep;
  bool _hasCompleted = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    _markOpacity = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.30, curve: Curves.easeOut),
    );
    _markScale = Tween<double>(begin: 0.84, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.42, curve: Curves.easeOutBack),
      ),
    );
    _vectorSweep = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.14, 0.68, curve: Curves.easeOutCubic),
    );
    _textOpacity = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.32, 0.68, curve: Curves.easeOut),
    );
    _textSlide = Tween<Offset>(
      begin: const Offset(0, 0.14),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.32, 0.68, curve: Curves.easeOutCubic),
      ),
    );
    _footerOpacity = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.42, 0.78, curve: Curves.easeOut),
    );
    _progressSweep = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.25, 0.96, curve: Curves.easeInOutCubic),
    );

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed && !_hasCompleted && mounted) {
        _hasCompleted = true;
        widget.onCompleted();
      }
    });

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: const Color(0xFF080D17),
        body: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            return Stack(
              fit: StackFit.expand,
              children: [
                // Deep obsidian-emerald gradient backdrop matching native launch
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFF080D17),
                        Color(0xFF0B1521),
                        Color(0xFF0D2C26),
                      ],
                    ),
                  ),
                ),
                // Subtle architectural grid overlay
                const CustomPaint(painter: _SplashGridPainter()),
                // Soft emerald radial aura behind the mark
                Center(
                  child: IgnorePointer(
                    child: Container(
                      width: 300,
                      height: 300,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            const Color(0xFF10B981).withValues(
                              alpha: 0.16 * _markOpacity.value,
                            ),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                // Main centered brand lockup
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 28,
                      vertical: 24,
                    ),
                    child: Column(
                      children: [
                        const Spacer(flex: 3),
                        FadeTransition(
                          opacity: _markOpacity,
                          child: ScaleTransition(
                            scale: _markScale,
                            child: TradeXBrandMark(
                              size: 104,
                              sweepProgress: _vectorSweep.value,
                              glowIntensity: 0.65 + 0.55 * _vectorSweep.value,
                            ),
                          ),
                        ),
                        const SizedBox(height: 26),
                        FadeTransition(
                          opacity: _textOpacity,
                          child: SlideTransition(
                            position: _textSlide,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                RichText(
                                  text: TextSpan(
                                    style: TextStyle(
                                      fontFamily: TradeXTypography.fontFamily,
                                      fontSize: 34,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: -0.9,
                                      height: 1.05,
                                    ),
                                    children: const [
                                      TextSpan(
                                        text: 'Trade',
                                        style: TextStyle(
                                          color: Color(0xFFF8FAFC),
                                        ),
                                      ),
                                      TextSpan(
                                        text: 'X',
                                        style: TextStyle(
                                          color: Color(0xFF34D399),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  AppConstants.appTagline,
                                  textAlign: TextAlign.center,
                                  style: TradeXTypography.body(
                                    const Color(0xFF94A3B8),
                                  ).copyWith(letterSpacing: 0.1),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const Spacer(flex: 3),
                        // Institutional bottom progress & engine badge
                        FadeTransition(
                          opacity: _footerOpacity,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 156,
                                height: 3,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF1E293B),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                alignment: Alignment.centerLeft,
                                child: FractionallySizedBox(
                                  widthFactor:
                                      _progressSweep.value.clamp(0.06, 1.0),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(999),
                                      gradient: const LinearGradient(
                                        colors: [
                                          Color(0xFF059669),
                                          Color(0xFF34D399),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 14),
                              FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      width: 6,
                                      height: 6,
                                      decoration: const BoxDecoration(
                                        color: Color(0xFF10B981),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      'NSE SIMULATED ENGINE  •  PAISE LEDGER',
                                      style: TradeXTypography.label(
                                        const Color(0xFF64748B),
                                      ).copyWith(
                                        fontSize: 10.5,
                                        letterSpacing: 0.9,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _SplashGridPainter extends CustomPainter {
  const _SplashGridPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF94A3B8).withValues(alpha: 0.035)
      ..strokeWidth = 1;
    const step = 48.0;
    for (double x = step; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = step; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
