import 'package:flutter/material.dart';
import 'package:drawly/core/theme/app_colors.dart';

class AppFonts {
  static const String pressStart2PFont = 'Press Start 2P';
  static const String roboto = 'Roboto';

  static const TextStyle regular = TextStyle(
    fontFamily: pressStart2PFont,
    fontWeight: FontWeight.w400,
    fontSize: 20,
    height: 1.0,
    color: AppColors.white,
  );

  static TextStyle regularBorder = regular.copyWith(
    foreground: Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..shader = AppColors.neonGradient.createShader(Rect.largest),
    shadows: const [Shadow(blurRadius: 5)],
  );

  static const TextStyle label = TextStyle(
    fontFamily: roboto,
    fontWeight: FontWeight.w400,
    fontSize: 12,
    height: 1.0,
    color: AppColors.grey,
  );

  static const TextStyle input = TextStyle(
    fontFamily: roboto,
    fontWeight: FontWeight.w400,
    fontSize: 14,
    height: 24 / 14,
    color: AppColors.grey,
  );

  static const TextStyle button = TextStyle(
    fontFamily: roboto,
    fontWeight: FontWeight.w500,
    fontSize: 17,
    height: 24 / 17,
    color: AppColors.white,
  );

  static const TextStyle appBarTitle = TextStyle(
    fontFamily: roboto,
    fontWeight: FontWeight.w500,
    fontSize: 17,
    height: 24 / 17,
    color: AppColors.white,
  );

  static const TextStyle error = TextStyle(
    fontFamily: roboto,
    fontWeight: FontWeight.w400,
    fontSize: 14,
    height: 1.0,
    color: AppColors.white,
  );

  static const TextStyle hint = TextStyle(
    fontFamily: roboto,
    fontWeight: FontWeight.w400,
    fontSize: 16,
    height: 1.5,
    color: AppColors.grey,
  );
}
