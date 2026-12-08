import 'package:flutter/material.dart';

/// Institutional fintech typography scale using bundled Inter font
/// and mandatory tabular numerals for financial alignment.
abstract final class TradeXTypography {
  static const String fontFamily = 'Inter';

  static const List<FontFeature> tabularFigures = [
    FontFeature.tabularFigures(),
  ];

  static TextStyle pageTitle(Color color) => TextStyle(
    fontFamily: fontFamily,
    fontSize: 21,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.45,
    height: 1.15,
    color: color,
  );

  static TextStyle sectionTitle(Color color) => TextStyle(
    fontFamily: fontFamily,
    fontSize: 11,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.85,
    height: 1.3,
    color: color,
  );

  static TextStyle stockSymbol(Color color) => TextStyle(
    fontFamily: fontFamily,
    fontSize: 15,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.2,
    height: 1.2,
    color: color,
  );

  static TextStyle body(Color color) => TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.4,
    color: color,
  );

  static TextStyle supporting(Color color) => TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.3,
    color: color,
  );

  static TextStyle label(Color color) => TextStyle(
    fontFamily: fontFamily,
    fontSize: 11,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.45,
    height: 1.2,
    color: color,
  );

  static TextStyle numericHero(Color color) => TextStyle(
    fontFamily: fontFamily,
    fontSize: 30,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.75,
    height: 1.1,
    fontFeatures: tabularFigures,
    color: color,
  );

  static TextStyle numericLarge(Color color) => TextStyle(
    fontFamily: fontFamily,
    fontSize: 18,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.35,
    height: 1.2,
    fontFeatures: tabularFigures,
    color: color,
  );

  static TextStyle numericMedium(Color color) => TextStyle(
    fontFamily: fontFamily,
    fontSize: 15,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.2,
    height: 1.2,
    fontFeatures: tabularFigures,
    color: color,
  );

  static TextStyle numericSmall(Color color) => TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.1,
    height: 1.25,
    fontFeatures: tabularFigures,
    color: color,
  );

  static TextStyle button(Color color) => TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.1,
    height: 1.2,
    color: color,
  );
}
