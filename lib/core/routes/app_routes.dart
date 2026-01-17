import 'package:flutter/material.dart';
import 'package:drawly/features/splash/splash_screen.dart';
import 'package:drawly/features/auth/auth_screen.dart';
import 'package:drawly/features/registration/registration_screen.dart';
import 'package:drawly/features/main/main_screen.dart';
import 'package:drawly/features/painter/painter_screen.dart';
import 'package:drawly/core/models/image_item.dart';

class AppRoutes {
  static const String splash = '/';
  static const String auth = '/auth';
  static const String registration = '/registration';
  static const String main = '/main';
  static const String painter = '/painter';

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return _buildRoute(const SplashScreen());
      case auth:
        return _buildRoute(const AuthScreen());
      case registration:
        return _buildRoute(const RegistrationScreen());
      case main:
        return _buildRoute(const MainScreen());
      case painter:
        final ImageItem? editImage = settings.arguments as ImageItem?;
        return _buildRoute(PainterScreen(editImage: editImage));
      default:
        return null;
    }
  }

  static PageRouteBuilder _buildRoute(Widget page) {
    return PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (_, _, _) => page,
      transitionsBuilder: (_, animation, _, child) =>
          FadeTransition(opacity: animation, child: child),
    );
  }
}
