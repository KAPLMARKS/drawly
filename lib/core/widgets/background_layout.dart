import 'package:flutter/material.dart';

class BackgroundLayout extends StatelessWidget {
  const BackgroundLayout({super.key, this.child});

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset('assets/images/background.png', fit: BoxFit.cover),
        Positioned(
          top: 32,
          child: Image.asset('assets/images/pattern.png', scale: 0.96),
        ),
        ...[if (child != null) child!],
      ],
    );
  }
}
