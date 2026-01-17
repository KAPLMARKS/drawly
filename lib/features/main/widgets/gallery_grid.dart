import 'package:flutter/material.dart';
import 'package:drawly/core/providers/gallery_provider.dart';

class GalleryGrid extends StatelessWidget {
  const GalleryGrid({
    super.key,
    required this.images,
    required this.onTapImage,
  });

  final List<ImageItem> images;
  final void Function(ImageItem image) onTapImage;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1,
        ),
        itemCount: images.length,
        itemBuilder: (context, index) {
          final image = images[index];
          return GestureDetector(
            onTap: () => onTapImage(image),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.memory(
                image.bytes,
                width: 156,
                height: 156,
                fit: BoxFit.cover,
                cacheWidth: 312,
                cacheHeight: 312,
              ),
            ),
          );
        },
      ),
    );
  }
}
