import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:open_minds/color/AppColors.dart';
import 'package:open_minds/front/items/text/FieldLabel.dart';
import 'package:open_minds/front/items/form/InputField.dart';
import 'package:open_minds/front/items/text/Heading.dart';
import 'package:open_minds/front/items/button/PrimaryButton.dart';

import '../../data/controller/LoginController.dart';
import 'register_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final LoginController _controller = LoginController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: SvgPicture.asset(
                    'lib/picture/vectorial/app_logo.svg',
                    height: 180,
                  ),
                ),

                const SizedBox(height: 40),
                const Heading("Bon retour sur Open Minds !"),
                const SizedBox(height: 30),

                const FieldLabel("Email"),
                const SizedBox(height: 8),
                InputField(
                  controller: _controller.emailController,
                  hint: "votre@email.com",
                ),

                const SizedBox(height: 20),

                const FieldLabel("Mot de passe"),
                const SizedBox(height: 8),
                InputField(
                  controller: _controller.passwordController,
                  hint: "••••••••",
                  isPassword: true,
                ),

                const SizedBox(height: 30),

                primary_button(
                  text: "Se Connecter",
                  color: AppColors.primary,
                  onPressed: () => _controller.handleLogin(context),
                ),

                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: const Text(
                      "Mot de passe oublié ?",
                      style: TextStyle(
                        color: AppColors.primary,
                        decoration: TextDecoration.underline,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                primary_button(
                  text: "Créer un compte",
                  color: AppColors.secondary,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const RegisterPage()),
                    );
                  },
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}