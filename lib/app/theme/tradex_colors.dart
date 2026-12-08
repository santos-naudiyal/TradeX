import 'package:flutter/material.dart';

/// Semantic color tokens for TradeX's light and dark themes.
@immutable
final class TradeXColors extends ThemeExtension<TradeXColors> {
  const TradeXColors({
    required this.background,
    required this.surface,
    required this.elevatedSurface,
    required this.textPrimary,
    required this.textSecondary,
    required this.accent,
    required this.accentSoft,
    required this.positive,
    required this.positiveSoft,
    required this.negative,
    required this.negativeSoft,
    required this.border,
    required this.heroStart,
    required this.heroEnd,
    required this.heroText,
    required this.heroMuted,
    required this.heroBorder,
  });

  final Color background;
  final Color surface;
  final Color elevatedSurface;
  final Color textPrimary;
  final Color textSecondary;
  final Color accent;
  final Color accentSoft;
  final Color positive;
  final Color positiveSoft;
  final Color negative;
  final Color negativeSoft;
  final Color border;
  final Color heroStart;
  final Color heroEnd;
  final Color heroText;
  final Color heroMuted;
  final Color heroBorder;

  static const light = TradeXColors(
    background: Color(0xFFF3F5F9),
    surface: Color(0xFFFFFFFF),
    elevatedSurface: Color(0xFFE9EEF5),
    textPrimary: Color(0xFF0B1220),
    textSecondary: Color(0xFF5E6A7E),
    accent: Color(0xFF059669),
    accentSoft: Color(0xFFE6F7F1),
    positive: Color(0xFF059669),
    positiveSoft: Color(0x1C059669),
    negative: Color(0xFFE11D48),
    negativeSoft: Color(0x1AE11D48),
    border: Color(0xFFE2E8F0),
    heroStart: Color(0xFF0B1320),
    heroEnd: Color(0xFF102A27),
    heroText: Color(0xFFF8FAFC),
    heroMuted: Color(0xFF94A3B8),
    heroBorder: Color(0xFF1E3538),
  );

  static const dark = TradeXColors(
    background: Color(0xFF080C12),
    surface: Color(0xFF101722),
    elevatedSurface: Color(0xFF172130),
    textPrimary: Color(0xFFF8FAFC),
    textSecondary: Color(0xFF8B9AB0),
    accent: Color(0xFF10B981),
    accentSoft: Color(0x2610B981),
    positive: Color(0xFF22C55E),
    positiveSoft: Color(0x2422C55E),
    negative: Color(0xFFFB7185),
    negativeSoft: Color(0x24FB7185),
    border: Color(0xFF1E293B),
    heroStart: Color(0xFF101B29),
    heroEnd: Color(0xFF0E2925),
    heroText: Color(0xFFF8FAFC),
    heroMuted: Color(0xFF94A3B8),
    heroBorder: Color(0xFF23383C),
  );

  @override
  TradeXColors copyWith({
    Color? background,
    Color? surface,
    Color? elevatedSurface,
    Color? textPrimary,
    Color? textSecondary,
    Color? accent,
    Color? accentSoft,
    Color? positive,
    Color? positiveSoft,
    Color? negative,
    Color? negativeSoft,
    Color? border,
    Color? heroStart,
    Color? heroEnd,
    Color? heroText,
    Color? heroMuted,
    Color? heroBorder,
  }) {
    return TradeXColors(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      elevatedSurface: elevatedSurface ?? this.elevatedSurface,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      accent: accent ?? this.accent,
      accentSoft: accentSoft ?? this.accentSoft,
      positive: positive ?? this.positive,
      positiveSoft: positiveSoft ?? this.positiveSoft,
      negative: negative ?? this.negative,
      negativeSoft: negativeSoft ?? this.negativeSoft,
      border: border ?? this.border,
      heroStart: heroStart ?? this.heroStart,
      heroEnd: heroEnd ?? this.heroEnd,
      heroText: heroText ?? this.heroText,
      heroMuted: heroMuted ?? this.heroMuted,
      heroBorder: heroBorder ?? this.heroBorder,
    );
  }

  @override
  TradeXColors lerp(covariant ThemeExtension<TradeXColors>? other, double t) {
    if (other is! TradeXColors) return this;
    return TradeXColors(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      elevatedSurface: Color.lerp(elevatedSurface, other.elevatedSurface, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      accentSoft: Color.lerp(accentSoft, other.accentSoft, t)!,
      positive: Color.lerp(positive, other.positive, t)!,
      positiveSoft: Color.lerp(positiveSoft, other.positiveSoft, t)!,
      negative: Color.lerp(negative, other.negative, t)!,
      negativeSoft: Color.lerp(negativeSoft, other.negativeSoft, t)!,
      border: Color.lerp(border, other.border, t)!,
      heroStart: Color.lerp(heroStart, other.heroStart, t)!,
      heroEnd: Color.lerp(heroEnd, other.heroEnd, t)!,
      heroText: Color.lerp(heroText, other.heroText, t)!,
      heroMuted: Color.lerp(heroMuted, other.heroMuted, t)!,
      heroBorder: Color.lerp(heroBorder, other.heroBorder, t)!,
    );
  }
}

extension TradeXColorContext on BuildContext {
  TradeXColors get colors => Theme.of(this).extension<TradeXColors>()!;
}
