import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:drawly/app.dart';
import 'package:drawly/core/services/connectivity_service.dart';
import 'package:drawly/core/services/notification_service.dart';
import 'package:drawly/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  await NotificationService.init();
  await ConnectivityService().init();
  
  runApp(const App());
}
