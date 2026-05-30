import 'package:flutter/material.dart';
import 'package:open_minds/data/api/auth_service.dart';
import 'package:open_minds/front/screens/main_navigation_shell.dart';
import 'package:open_minds/front/screens/login_page.dart';
import 'package:open_minds/front/screens/profile_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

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
      // L'app démarre sur le shell si connecté
      home: isConnected ? const MainNavigationShell() : const LoginPage(),
      //home : const LoginPage(),
    );
  }
}
