import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart'; // Ce fichier est généré par FlutterFire CLI
import 'utils/app_theme.dart';
import 'views/index.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // Obligatoire pour les appels async avant runApp
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UniMate',
      theme: AppTheme.theme,
      home: const SplashScreen(),
    );
  }
}
