import 'package:flutter/material.dart';
import 'package:open_minds/data/api/login.dart';
import 'package:open_minds/front/items/common/AppToast.dart';
import '../../screens/etat_formations.dart';

class LoginController {
  // Centralisation des contrôleurs de texte
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  void dispose() {
    emailController.dispose();
    passwordController.dispose();
  }

  /// Gère la logique de connexion : Validation -> Appel API -> Navigation
  Future<void> handleLogin(BuildContext context) async {
    final email = emailController.text.trim();
    final password = passwordController.text;

    // 1. GESTION DES ERREURS (Validation locale)
    if (email.isEmpty || password.isEmpty) {
      AppToast.show(context, "Veuillez remplir tous les champs.");
      return;
    }

    if (!RegExp(r'.+@.+\..+').hasMatch(email)) {
      AppToast.show(context, "L'adresse email n'est pas valide.");
      return;
    }

    // 2. APPEL API (Déporté dans la classe LoginApi)
    LoginApi api = LoginApi();
    bool success = await api.login(email, password);

    if (success) {
      // 3. NAVIGATION (Uniquement si l'API valide la connexion)
      if (!context.mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const EtatFormationsScreen()),
      );
    } else {
      if (!context.mounted) return;
      AppToast.show(context, "Email ou mot de passe incorrect.");
    }
  }
}
