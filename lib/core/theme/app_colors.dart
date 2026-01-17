import 'package:flutter/material.dart';

class AppColors {
  // Primary colors
  static const Color primaryPurple = Color(0xFF8924E7);
  static const Color secondaryPurple = Color(0xFF6A46F9);

  // Grey palette
  static const Color grey = Color(0xFF87858F);
  static const Color darkGrey = Color(0xFF404040);
  static const Color almostBlack = Color(0xFF131313);

  // Basic colors
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color transparent = Colors.transparent;
  static const Color red = Colors.red;

  // Overlay colors
  static const Color whiteOverlay20 = Color(0x33FFFFFF);
  static const Color lightGreyOverlay20 = Color(0x33E3E3E3);
  static const Color greyOverlay01 = Color(0x03C4C4C4);
  static const Color purpleShadow = Color(0x4D604490);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [primaryPurple, secondaryPurple],
  );

  static const LinearGradient neonGradient = LinearGradient(
    colors: [primaryPurple, secondaryPurple],
  );
}
