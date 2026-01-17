import 'package:flutter/material.dart';
import 'package:drawly/core/providers/gallery_provider.dart';
import 'package:drawly/core/widgets/skeleton_loader.dart';
import 'package:drawly/features/main/widgets/error_state.dart';
import 'package:drawly/features/main/widgets/empty_state.dart';
import 'package:drawly/features/main/widgets/gallery_grid.dart';
import 'package:provider/provider.dart';

class GalleryContent extends StatelessWidget {
  const GalleryContent({
    super.key,
    required this.onTapImage,
    required this.onCreatePost,
  });

  final void Function(ImageItem image) onTapImage;
  final VoidCallback onCreatePost;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<GalleryProvider>();

    return switch (provider.state) {
      GalleryState.loading => const GallerySkeletonGrid(),
      GalleryState.noConnection => NoConnectionWidget(
          onRetry: () => provider.loadImages(),
        ),
      GalleryState.error => ErrorState(onRefresh: () => provider.loadImages()),
      GalleryState.loaded => provider.hasImages
          ? GalleryGrid(images: provider.images, onTapImage: onTapImage)
          : EmptyState(onCreatePost: onCreatePost),
    };
  }
}
