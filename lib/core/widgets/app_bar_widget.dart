import 'dart:ui';

import 'package:flutter/material.dart';

class AppBarWidget extends StatelessWidget {
  const AppBarWidget({
    super.key,
    required this.title,
    required this.leading,
    this.actions,
  });

  final Widget title;
  final Widget leading;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        bottomLeft: Radius.circular(8),
        bottomRight: Radius.circular(8),
      ),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
        child: Container(
          width: double.infinity,
          height: 102,
          decoration: BoxDecoration(
            color: const Color(0x03C4C4C4),
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(8),
              bottomRight: Radius.circular(8),
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0x33E3E3E3),
                blurRadius: 40,
                offset: Offset(0, 1),
                blurStyle: BlurStyle.inner,
              ),
              BoxShadow(
                color: Color(0x4D604490),
                blurRadius: 68,
                spreadRadius: -64,
                offset: Offset(0, -82),
                blurStyle: BlurStyle.inner,
              ),
            ],
          ),
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Center(child: title),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      leading,
                      if (actions != null)
                        Row(children: actions!)
                      else
                        const SizedBox(width: 40),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
