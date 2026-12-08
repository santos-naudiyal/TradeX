import 'package:flutter/material.dart';
import 'package:tradex/app/theme/tradex_typography.dart';

/// Refined squircle ticker monogram badge with distinct brand-calibrated accents
/// for each of TradeX's 10 supported NSE instruments.
class StockAvatarBadge extends StatelessWidget {
  const StockAvatarBadge({
    super.key,
    required this.symbol,
    this.size = 40,
  });

  final String symbol;
  final double size;

  static const Map<String, (String code, Color tint)> _palette = {
    'RELIANCE': ('RL', Color(0xFF0284C7)),
    'TCS': ('TC', Color(0xFF4F46E5)),
    'INFY': ('IN', Color(0xFF0EA5E9)),
    'HDFCBANK': ('HD', Color(0xFF1D4ED8)),
    'ICICIBANK': ('IC', Color(0xFFEA580C)),
    'SBIN': ('SB', Color(0xFF2563EB)),
    'ITC': ('IT', Color(0xFFD97706)),
    'LT': ('LT', Color(0xFF0D9488)),
    'BHARTIARTL': ('BH', Color(0xFFDC2626)),
    'AXISBANK': ('AX', Color(0xFF9333EA)),
  };

  @override
  Widget build(BuildContext context) {
    final upper = symbol.trim().toUpperCase();
    final entry = _palette[upper];
    final code = entry?.$1 ?? (upper.length >= 2 ? upper.substring(0, 2) : upper);
    final tint = entry?.$2 ?? const Color(0xFF059669);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            tint.withValues(alpha: isDark ? 0.24 : 0.14),
            tint.withValues(alpha: isDark ? 0.10 : 0.06),
          ],
        ),
        borderRadius: BorderRadius.circular(size * 0.28),
        border: Border.all(
          color: tint.withValues(alpha: isDark ? 0.38 : 0.22),
          width: 1,
        ),
      ),
      child: Text(
        code,
        style: TextStyle(
          fontFamily: TradeXTypography.fontFamily,
          fontSize: size * 0.34,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
          color: isDark ? Color.lerp(tint, Colors.white, 0.35)! : tint,
        ),
      ),
    );
  }
}
