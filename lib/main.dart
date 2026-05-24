import 'package:flutter/material.dart';
import 'package:open_minds/data/api/auth_service.dart';
import 'package:open_minds/screens/etat_formations.dart';
import 'package:open_minds/screens/section_editor.dart';
import 'package:open_minds/test_widget.dart';

import 'front/login_page.dart';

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
      home : const SectionEditorPage()
      //home: isConnected ? const EtatFormationsScreen() : const LoginPage(),
    );
  }
}