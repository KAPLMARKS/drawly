import 'package:flutter/material.dart';
import 'package:drawly/core/theme/app_fonts.dart';

class NeonText extends StatelessWidget {
  const NeonText({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Text(text, style: AppFonts.regularBorder),
        Text(text, style: AppFonts.regular),
      ],
    );
  }
}
