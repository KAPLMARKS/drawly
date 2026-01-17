import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:drawly/core/providers/gallery_provider.dart';
import 'package:drawly/core/providers/painter_provider.dart';
import 'package:drawly/core/theme/app_fonts.dart';
import 'package:drawly/core/widgets/app_bar_widget.dart';
import 'package:drawly/core/widgets/background_layout.dart';
import 'package:drawly/features/painter/widgets/painter_toolbar.dart';
import 'package:drawly/features/painter/widgets/painter_canvas.dart';
import 'package:provider/provider.dart';

class PainterScreen extends StatelessWidget {
  final ImageItem? editImage;

  const PainterScreen({super.key, this.editImage});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => PainterProvider()..initWithImage(editImage?.bytes),
      child: Builder(
        builder: (context) {
          final provider = context.watch<PainterProvider>();
          return Scaffold(
            body: BackgroundLayout(
              child: Column(
                children: [
                  AppBarWidget(
                    leading: GestureDetector(
                      onTap: () => Navigator.of(context).pop(),
                      child: SvgPicture.asset('assets/icons/arrow_left.svg', width: 24, height: 24),
                    ),
                    title: Text(
                      editImage != null ? 'Редактирование' : 'Новое изображение',
                      style: AppFonts.appBarTitle,
                    ),
                    actions: [
                      GestureDetector(
                        onTap: provider.isSaving ? null : provider.saveImage,
                        child: SvgPicture.asset('assets/icons/check.svg', width: 24, height: 24),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  PainterToolbar(
                    brushKey: provider.brushKey,
                    paletteKey: provider.paletteKey,
                    onShare: provider.shareImage,
                    onPickImage: provider.pickImageFromGallery,
                    onBrush: () => provider.showBrushOverlay(context),
                    onEraser: provider.setEraserMode,
                    onPalette: () => provider.showColorOverlay(context),
                  ),
                  const SizedBox(height: 16),
                  PainterCanvas(
                    backgroundFile: provider.backgroundFile,
                    controller: provider.controller,
                    onCreateCanvas: editImage == null ? provider.createWhiteCanvas : null,
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
