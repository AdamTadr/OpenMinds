import 'package:flutter/material.dart';
import 'package:open_minds/data/api/login.dart';
import 'package:open_minds/data/models/user.dart';
import 'package:open_minds/front/items/common/AppToast.dart';
import 'package:open_minds/front/screens/main_navigation_shell.dart';

class LoginController {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // Libération des ressources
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

    print("--------------------------------------------------");
    print("📡 [LOGIN] Tentative de connexion pour : $email");

    // 2. Appel à l'API
    LoginApi api = LoginApi();
    bool success = await api.login(email, password);

    if (success) {
      print("✅ [LOGIN] Connexion réussie !");
      print("👤 Utilisateur : ${User.currentUser?.fullName}");
      print("👥 Groupe ID : ${User.currentUser?.idGroup}");
      print("🔑 Token : ${User.currentUser?.token}");

      // Redirection vers le shell de navigation
      if (!context.mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const MainNavigationShell()),
      );
    } else {
      print("❌ [LOGIN] Échec de la connexion.");
      // Message d'erreur si échec (identifiants incorrects ou serveur HS)
      if (!context.mounted) return;
      AppToast.show(context, "Email ou mot de passe incorrect.");
    }
    print("--------------------------------------------------");
  }
}
