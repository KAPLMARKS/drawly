import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:drawly/core/providers/gallery_provider.dart';
import 'package:drawly/core/theme/app_fonts.dart';
import 'package:drawly/core/widgets/app_bar_widget.dart';
import 'package:drawly/core/widgets/background_layout.dart';
import 'package:drawly/features/main/widgets/gallery_content.dart';
import 'package:drawly/features/painter/painter_screen.dart';
import 'package:drawly/features/auth/auth_screen.dart';
import 'package:provider/provider.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  void _logout(BuildContext context) async {
    final navigator = Navigator.of(context);
    await FirebaseAuth.instance.signOut();
    navigator.pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const AuthScreen()),
      (route) => false,
    );
  }

  void _goToPainter(BuildContext context, {ImageItem? image}) {
    final galleryProvider = context.read<GalleryProvider>();
    Navigator.of(context).push(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 300),
        pageBuilder: (_, _, _) => PainterScreen(editImage: image),
        transitionsBuilder: (_, animation, _, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    ).then((_) {
      galleryProvider.loadImages();
    });
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => GalleryProvider(),
      child: Consumer<GalleryProvider>(
        builder: (context, provider, _) {
          return Scaffold(
            body: BackgroundLayout(
              child: Column(
                children: [
                  AppBarWidget(
                    leading: GestureDetector(
                      onTap: () => _logout(context),
                      child: SvgPicture.asset('assets/icons/logout.svg'),
                    ),
                    title: Text('Галерея', style: AppFonts.appBarTitle),
                    actions: [
                      GestureDetector(
                        onTap: () => _goToPainter(context),
                        child: SvgPicture.asset('assets/icons/valik.svg'),
                      ),
                    ],
                  ),
                  Expanded(
                    child: GalleryContent(
                      onTapImage: (image) => _goToPainter(context, image: image),
                      onCreatePost: () => _goToPainter(context),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
