import 'package:flutter/material.dart';
import 'package:drawly/core/widgets/tool_circle.dart';

class PainterToolbar extends StatelessWidget {
  const PainterToolbar({
    super.key,
    required this.brushKey,
    required this.paletteKey,
    required this.onShare,
    required this.onPickImage,
    required this.onBrush,
    required this.onEraser,
    required this.onPalette,
  });

  final GlobalKey brushKey;
  final GlobalKey paletteKey;
  final VoidCallback onShare;
  final VoidCallback onPickImage;
  final VoidCallback onBrush;
  final VoidCallback onEraser;
  final VoidCallback onPalette;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          ToolCircle(iconPath: 'assets/icons/download.svg', onTap: onShare),
          ToolCircle(iconPath: 'assets/icons/gallery.svg', onTap: onPickImage),
          ToolCircle(
            key: brushKey,
            iconPath: 'assets/icons/pencil.svg',
            onTap: onBrush,
          ),
          ToolCircle(iconPath: 'assets/icons/clear.svg', onTap: onEraser),
          ToolCircle(
            key: paletteKey,
            iconPath: 'assets/icons/palette.svg',
            onTap: onPalette,
          ),
        ],
      ),
    );
  }
}
