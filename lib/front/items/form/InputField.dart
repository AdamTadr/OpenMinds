import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.darts.dart';

class InputField extends StatelessWidget {
  final TextEditingController? controller;
  final String hint;
  final int maxLines;
  const InputField({super.key, this.controller, this.hint = '', this.maxLines = 1});

  @override
  Widget build(BuildContext context) => TextField(
    controller: controller,
    maxLines: maxLines,
    style: const TextStyle(color: AppColors.textPrimary, fontSize: 14),
    decoration: InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: AppColors.textHint, fontSize: 14),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.border)),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.primary)),
      filled: true,
      fillColor: AppColors.white,
    ),
  );
}
