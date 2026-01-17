import 'package:flutter/material.dart';
import 'package:drawly/core/theme/app_colors.dart';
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
    final backgroundColor = switch ((disabled, type)) {
      (true, _) => AppColors.grey,
      (false, ButtonType.white) => AppColors.white,
      (false, _) => null,
    };

    final gradient = switch ((disabled, type)) {
      (true, _) => null,
      (false, ButtonType.gradient) => AppColors.primaryGradient,
      (false, _) => null,
    };

    final textColor = switch ((disabled, type)) {
      (true, _) => AppColors.darkGrey,
      (false, ButtonType.gradient) => AppColors.white,
      (false, _) => AppColors.almostBlack,
    };

    return Container(
      height: 48,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        gradient: gradient,
        color: backgroundColor,
      ),
      child: Material(
        color: AppColors.transparent,
        child: InkWell(
          onTap: switch ((disabled, isLoading)) {
            (true, _) => null,
            (_, true) => null,
            (false, false) => onPressed,
          },
          borderRadius: BorderRadius.circular(8),
          child: Center(
            child: switch (isLoading) {
              true => SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator.adaptive(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(textColor),
                  ),
                ),
              false => Text(text, style: AppFonts.button.copyWith(color: textColor)),
            },
          ),
        ),
      ),
    );
  }
}
