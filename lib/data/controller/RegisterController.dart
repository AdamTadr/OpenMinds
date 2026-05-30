import 'package:flutter/material.dart';
import '../../front/screens/join_group_page.dart';
import '../api/register.dart';
import '../../front/items/common/AppToast.dart';

class RegisterController {
  final TextEditingController nomController = TextEditingController();
  final TextEditingController prenomController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  void dispose() {
    nomController.dispose();
    prenomController.dispose();
    cityController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
  }

  Future<void> validateForm(BuildContext context, String accountType) async {
    final nom = nomController.text.trim();
    final prenom = prenomController.text.trim();
    final city = cityController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text;
    final confirmPassword = confirmPasswordController.text;

    if (nom.isEmpty || prenom.isEmpty || city.isEmpty || email.isEmpty || password.isEmpty) {
      AppToast.show(context, "Tous les champs sont requis.");
      return;
    }
    if (password != confirmPassword) {
      AppToast.show(context, "Les mots de passe ne correspondent pas.");
      return;
    }

    // 1 - Bénévole, 2 - Formateur, 3 - Admin
    String typeId = (accountType == "Compte Bénévole") 
        ? "1" 
        : (accountType == "Compte Formateur" ? "2" : "3");

    RegisterApi api = RegisterApi();
    bool success = await api.register(nom, prenom, city, email, password, typeId);

    if (success) {
      if (!context.mounted) return;
      // Après inscription, on va vers la page pour rejoindre un groupe
      Navigator.pushReplacement(
          context, 
          MaterialPageRoute(builder: (context) => const JoinGroupPage())
      );
    } else {
      if (!context.mounted) return;
      AppToast.show(context, "Erreur lors de l'inscription. Vérifiez votre connexion ou vos identifiants.");
    }
  }
}
