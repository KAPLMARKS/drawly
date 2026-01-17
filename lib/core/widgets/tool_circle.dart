import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ToolCircle extends StatelessWidget {
  const ToolCircle({
    super.key,
    required this.iconPath,
    this.onTap,
    this.padding = const EdgeInsets.only(left: 8),
  });

  final String iconPath;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(100),
          child: Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: const Color(0x33FFFFFF),
              borderRadius: BorderRadius.circular(100),
            ),
            alignment: Alignment.center,
            child: SvgPicture.asset(
              iconPath,
              width: 20,
              height: 20,
            ),
          ),
        ),
      ),
    );
  }
}
