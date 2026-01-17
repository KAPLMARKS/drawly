import 'package:flutter/material.dart';
import 'package:drawly/core/theme/app_fonts.dart';

enum ButtonType { gradient, white }

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final ButtonType type;
  final bool disabled;
  final bool isLoading;

  const AppButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.type = ButtonType.gradient,
    this.disabled = false,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final backgroundColor = disabled
        ? const Color(0xFF87858F)
        : type == ButtonType.white
        ? Colors.white
        : null;

    final gradient = disabled
        ? null
        : type == ButtonType.gradient
        ? const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF8924E7), Color(0xFF6A46F9)],
          )
        : null;

    final textColor = disabled
        ? const Color(0xFF404040)
        : type == ButtonType.gradient
        ? Colors.white
        : const Color(0xFF131313);

    return Container(
      height: 48,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        gradient: gradient,
        color: backgroundColor,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: (disabled || isLoading) ? null : onPressed,
          borderRadius: BorderRadius.circular(8),
          child: Center(
            child: isLoading
                ? SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator.adaptive(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(textColor),
                    ),
                  )
                : Text(text, style: AppFonts.button.copyWith(color: textColor)),
          ),
        ),
      ),
    );
  }
}
