import 'package:flutter/material.dart';
import 'package:open_minds/data/api/auth_service.dart';
import 'package:open_minds/front/screens/creer_formation.dart';
import 'package:open_minds/front/screens/login_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Tentative de reconnexion automatique via le token stocké
  bool isConnected = await AuthService.tryAutoLogin();

  runApp(MonApp(isConnected: isConnected));
}

class MonApp extends StatelessWidget {
  final bool isConnected;

  const MonApp({super.key, required this.isConnected});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'OpenMinds',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Colors.white,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
        ),
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: isConnected ? const CreerFormationScreen() : const LoginPage(),
    );
  }
}
