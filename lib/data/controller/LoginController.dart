import 'package:flutter/material.dart';
import '../../TestWidget.dart';
import '../api/login.dart';

class LoginController {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // On libère la mémoire
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
  }

  // Logique principale de connexion
  Future<void> handleLogin(BuildContext context) async {
    final email = emailController.text.trim();
    final password = passwordController.text;

    // 1. Validation locale
    if (email.isEmpty || password.isEmpty) {
      _showToast(context, "Veuillez remplir tous les champs.");
      return;
    }

    if (!RegExp(r'.+@.+\..+').hasMatch(email)) {
      _showToast(context, "L'email est invalide.");
      return;
    }

    // 2. Appel à l'API
    LoginApi api = LoginApi();
    bool success = await api.login(email, password);

    if (success) {
      // Redirection si succès
      if (!context.mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const TestWidget()),
      );
    } else {
      // Message d'erreur si échec (identifiants incorrects ou serveur HS)
      if (!context.mounted) return;
      _showToast(context, "Email ou mot de passe incorrect.");
    }
  }

  void _showToast(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.redAccent,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }
}