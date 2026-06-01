import 'package:flutter/material.dart';
import 'colors.dart';

class AppTextStyles {
  static const String fontFamily = 'Manrope';

  static const TextStyle appName = TextStyle(
    fontFamily: fontFamily,
    fontSize: 40,
    fontWeight: FontWeight.w800,
    color: AppColors.textPrimary,
    letterSpacing: -0.8, // -0.02em approx
  );

  static const TextStyle tagline = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: 1.5,
  );

  static const TextStyle loading = TextStyle(
    fontFamily: fontFamily,
    fontSize: 11,
    fontWeight: FontWeight.w700,
    color: AppColors.textMuted,
    letterSpacing: 0.5,
  );



  /// App Bar Title
static const TextStyle appBarTitle = TextStyle(
  fontFamily: fontFamily,
  fontSize: 22,
  fontWeight: FontWeight.w800,
  color: AppColors.primary,
);

/// Section Heading
static const TextStyle sectionTitle = TextStyle(
  fontFamily: fontFamily,
  fontSize: 28,
  fontWeight: FontWeight.w700,
  color: AppColors.textPrimary,
);

/// Card Title
static const TextStyle cardTitle = TextStyle(
  fontFamily: fontFamily,
  fontSize: 16,
  fontWeight: FontWeight.w700,
  color: AppColors.textPrimary,
);

/// Small Label
static const TextStyle label = TextStyle(
  fontFamily: fontFamily,
  fontSize: 12,
  fontWeight: FontWeight.w700,
  color: AppColors.textSecondary,
  letterSpacing: 0.6,
);

/// Body Secondary
static const TextStyle bodySecondary = TextStyle(
  fontFamily: fontFamily,
  fontSize: 14,
  fontWeight: FontWeight.w500,
  color: AppColors.textSecondary,
);

/// Amount
static const TextStyle amount = TextStyle(
  fontFamily: fontFamily,
  fontSize: 18,
  fontWeight: FontWeight.w700,
  color: AppColors.textPrimary,
);
}