import 'package:flutter/material.dart';
import 'urbont_colors.dart';

class URBONTTypography {
  static const primaryFont = 'Helvetica';
  static const displayFont = 'MuseoModerno';

  // Display styles (Museo Moderno)
  static const h1 = TextStyle(
    fontFamily: displayFont,
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: URBONTColors.textPrimary,
    height: 1.2,
    letterSpacing: -0.5,
  );

  static const h2 = TextStyle(
    fontFamily: displayFont,
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: URBONTColors.textPrimary,
    height: 1.3,
    letterSpacing: -0.3,
  );

  static const h3 = TextStyle(
    fontFamily: displayFont,
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: URBONTColors.textPrimary,
    height: 1.4,
  );

  // Body styles (Helvetica)
  static const body = TextStyle(
    fontFamily: primaryFont,
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: URBONTColors.textPrimary,
    height: 1.5,
  );

  static const label = TextStyle(
    fontFamily: primaryFont,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: URBONTColors.textPrimary,
    height: 1.4,
  );

  static const caption = TextStyle(
    fontFamily: primaryFont,
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: URBONTColors.textSecondary,
    height: 1.3,
  );

  static const button = TextStyle(
    fontFamily: primaryFont,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 1.2,
    letterSpacing: 0.5,
  );
}
