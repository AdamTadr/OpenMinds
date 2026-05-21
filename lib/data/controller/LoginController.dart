import 'package:flutter/material.dart';
import 'package:open_minds/test_widget.dart';
import 'package:open_minds/data/api/login.dart';
import 'package:open_minds/front/items/common/AppToast.dart';

import '../../screens/etat_formations.dart';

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
      AppToast.show(context, "Veuillez remplir tous les champs.");
      return;
    }

    if (!RegExp(r'.+@.+\..+').hasMatch(email)) {
      AppToast.show(context, "L'email est invalide.");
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
        MaterialPageRoute(builder: (context) => const EtatFormationsScreen()),
      );
    } else {
      // Message d'erreur si échec (identifiants incorrects ou serveur HS)
      if (!context.mounted) return;
      AppToast.show(context, "Email ou mot de passe incorrect.");
    }
  }
}
