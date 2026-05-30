import 'package:flutter/material.dart';

import 'package:open_minds/color/AppColors.dart';
import 'package:open_minds/front/items/text/FieldLabel.dart';
import 'package:open_minds/front/items/form/InputField.dart';
import 'package:open_minds/front/items/button/PrimaryButton.dart';
import 'package:open_minds/front/items/form/DropdownField.dart';
import 'package:open_minds/front/items/text/Heading.dart';

import '../../data/controller/RegisterController.dart';


class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final RegisterController _logic = RegisterController();

  final List<String> _accountTypes = [
    "Compte Bénévole",
    "Compte Formateur",
    "Compte Administrateur"
  ];
  String _selectedType = "Compte Bénévole";

  @override
  void dispose() {
    _logic.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 40.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Heading("Créer un compte"),
                const SizedBox(height: 30),

                const FieldLabel("Nom"),
                const SizedBox(height: 8),
                InputField(controller: _logic.nomController, hint: "Ex: Dupont"),

                const SizedBox(height: 8),

                const FieldLabel("Prénom"),
                const SizedBox(height: 8),
                InputField(controller: _logic.prenomController, hint: "Ex: Jean"),

                const SizedBox(height: 20),

                const FieldLabel("Ville"),
                const SizedBox(height: 8),
                InputField(controller: _logic.cityController, hint: "Ex: Paris"),

                const SizedBox(height: 8),

                const FieldLabel("Email"),
                const SizedBox(height: 8),
                InputField(controller: _logic.emailController, hint: "jean.dupont@email.com"),

                const SizedBox(height: 8),

                const FieldLabel("Mot de passe"),
                const SizedBox(height: 8),
                InputField(
                    controller: _logic.passwordController,
                    hint: "••••••••",
                    isPassword: true
                ),

                const SizedBox(height: 8),

                const FieldLabel("Confirmation du mot de passe"),
                const SizedBox(height: 8),
                InputField(
                    controller: _logic.confirmPasswordController,
                    hint: "••••••••",
                    isPassword: true
                ),

                const SizedBox(height: 20),

                const FieldLabel("Type de compte"),
                const SizedBox(height: 8),
                DropdownField(
                  value: _selectedType,
                  items: _accountTypes,
                  onChanged: (val) => setState(() => _selectedType = val!),
                ),

                const SizedBox(height: 20),

                primary_button(
                  text: "Valider l'inscription",
                  color: AppColors.primary,
                  onPressed: () => _logic.validateForm(context, _selectedType),
                ),

                const SizedBox(height: 10),

                Center(
                  child: TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text(
                      "Déjà inscrit ? Se connecter",
                      style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
