import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_painter/image_painter.dart';

class PainterCanvas extends StatelessWidget {
  const PainterCanvas({
    super.key,
    required this.backgroundFile,
    required this.controller,
    this.onCreateCanvas,
  });

  final File? backgroundFile;
  final ImagePainterController controller;
  final void Function(double width, double height)? onCreateCanvas;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: LayoutBuilder(
          builder: (context, constraints) {
            if (backgroundFile == null) {
              if (onCreateCanvas != null) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  onCreateCanvas!(constraints.maxWidth, constraints.maxHeight);
                });
              }
              return Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Center(child: CircularProgressIndicator()),
              );
            }

            return ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: ImagePainter.file(
                backgroundFile!,
                key: ValueKey(backgroundFile!.path),
                controller: controller,
                scalable: false,
                showControls: false,
              ),
            );
          },
        ),
      ),
    );
  }
}
