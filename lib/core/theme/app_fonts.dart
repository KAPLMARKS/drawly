import 'package:flutter/material.dart';

class AppFonts {
  static const String pressStart2PFont = 'Press Start 2P';
  static const String roboto = 'Roboto';

  static const TextStyle regular = TextStyle(
    fontFamily: pressStart2PFont,
    fontWeight: FontWeight.w400,
    fontSize: 20,
    height: 1.0,
    color: Colors.white,
  );

  static TextStyle regularBorder = regular.copyWith(
    foreground: Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..shader = const LinearGradient(
        colors: [Color(0xFF8924E7), Color(0xFF6A46F9)],
      ).createShader(Rect.largest),
    shadows: const [Shadow(blurRadius: 5)],
  );

  static const TextStyle label = TextStyle(
    fontFamily: roboto,
    fontWeight: FontWeight.w400,
    fontSize: 12,
    height: 1.0,
    color: Color(0xFF87858F),
  );

  static const TextStyle input = TextStyle(
    fontFamily: roboto,
    fontWeight: FontWeight.w400,
    fontSize: 14,
    height: 24 / 14,
    color: Color(0xFF87858F),
  );

  static const TextStyle button = TextStyle(
    fontFamily: roboto,
    fontWeight: FontWeight.w500,
    fontSize: 17,
    height: 24 / 17,
    color: Colors.white,
  );

  static const TextStyle appBarTitle = TextStyle(
    fontFamily: roboto,
    fontWeight: FontWeight.w500,
    fontSize: 17,
    height: 24 / 17,
    color: Colors.white,
  );
}
