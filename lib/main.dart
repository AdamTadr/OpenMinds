import 'package:flutter/material.dart';
import 'package:open_minds/UI/screens/profile/profile_screen.dart';
import 'data/login.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LoginApi().login('alice.martin@test.com', 'Test@123456');
  runApp(const MonApp());
}

class MonApp extends StatelessWidget {
  const MonApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'OpenMinds',
      home: const ProfileScreen(),
    );
  }
}
