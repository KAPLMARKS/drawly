import 'package:flutter/material.dart';
import 'package:drawly/core/routes/app_routes.dart';
import 'package:drawly/core/widgets/background_layout.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _goNextPage();
  }

  Future<void> _goNextPage() async {
    await Future.delayed(const Duration(seconds: 1));

    if (!mounted) return;

    Navigator.of(context).pushReplacementNamed(AppRoutes.auth);
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: BackgroundLayout());
  }
}
