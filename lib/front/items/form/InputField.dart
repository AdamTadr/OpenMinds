import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';

/// Champ de saisie générique avec gestion optionnelle du mot de passe.
class InputField extends StatefulWidget {
  final TextEditingController? controller;
  final String hint;
  final int maxLines;
  final bool isPassword;
  final TextInputType keyboardType;
  final TextInputAction? textInputAction;

  const InputField({
    super.key,
    this.controller,
    this.hint = '',
    this.maxLines = 1,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
    this.textInputAction,
  });

  @override
  State<InputField> createState() => _InputFieldState();
}

class _InputFieldState extends State<InputField> {
  bool _obscureText = true;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.isPassword;
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: widget.controller,
      maxLines: widget.isPassword ? 1 : widget.maxLines,
      obscureText: _obscureText,
      keyboardType: widget.keyboardType,
      textInputAction: widget.textInputAction,
      style: const TextStyle(color: AppColors.textPrimary, fontSize: 14),
      decoration: InputDecoration(
        hintText: widget.hint,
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
        suffixIcon: widget.isPassword
            ? IconButton(
                icon: Icon(
                  _obscureText ? Icons.visibility_off : Icons.visibility,
                  color: AppColors.textHint,
                  size: 20,
                ),
                onPressed: () => setState(() => _obscureText = !_obscureText),
              )
            : null,
      ),
    );
  }
}
