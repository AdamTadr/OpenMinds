import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';

class InputField extends StatelessWidget {
  final TextEditingController? controller;
  final String hint;
  final int maxLines;
  final bool isPassword; // Nouveau paramètre

  const InputField({
    super.key,
    this.controller,
    this.hint = '',
    this.maxLines = 1,
    this.isPassword = false, // Par défaut à false pour les champs classiques
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      // Si c'est un mot de passe, on force maxLines à 1 pour éviter les erreurs Flutter
      maxLines: isPassword ? 1 : maxLines,
      // Cache le texte si isPassword est vrai
      obscureText: isPassword,
      style: const TextStyle(color: AppColors.textPrimary, fontSize: 14),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: AppColors.textHint, fontSize: 14),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: AppColors.border)
        ),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: AppColors.primary)
        ),
        filled: true,
        fillColor: AppColors.white,
      ),
    );
  }
}