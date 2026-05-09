import 'package:flutter/material.dart';
import '../../TestWidget.dart';
import '../api/register.dart';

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
      _showMsg(context, "Tous les champs sont requis.");
      return;
    }
    if (password != confirmPassword) {
      _showMsg(context, "Les mots de passe ne correspondent pas.");
      return;
    }

    String typeId = (accountType == "Compte Utilisateur") ? "1" : (accountType == "Compte Bénévole" ? "2" : "3");

    RegisterApi api = RegisterApi();
    bool success = await api.register(nom, prenom, city, email, password, typeId);

    if (success) {
      if (!context.mounted) return;
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const TestWidget()));
    } else {
      if (!context.mounted) return;
      _showMsg(context, "Erreur lors de l'inscription. Vérifiez votre connexion ou vos identifiants.");
    }
  }

  void _showMsg(BuildContext context, String m) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(m),
      backgroundColor: Colors.redAccent,
      behavior: SnackBarBehavior.floating,
    ));
  }
}
