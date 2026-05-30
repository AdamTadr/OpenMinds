import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';

enum AnswerState { idle, selected, correct, incorrect }

class QuizAnswerOption extends StatelessWidget {
  final String text;
  final AnswerState state;
  final VoidCallback? onTap;

  const QuizAnswerOption({
    super.key,
    required this.text,
    this.state = AnswerState.idle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Définition des couleurs selon l'état
    final (Color borderColor, Color bgColor, Color textColor, Color iconColor, IconData icon) =
    switch (state) {
      AnswerState.idle     => (AppColors.border,   AppColors.white,                AppColors.textPrimary,   AppColors.textHint, Icons.radio_button_unchecked),
      AnswerState.selected => (AppColors.sessionBlue, const Color(0xFFEFF6FF),        AppColors.sessionBlue,    AppColors.sessionBlue, Icons.check_circle),
      AnswerState.correct  => (AppColors.success,  const Color(0xFFF0FFF4),        AppColors.success,        AppColors.success,  Icons.check_circle),
      AnswerState.incorrect=> (AppColors.error,    const Color(0xFFFFF0F0),        AppColors.error,          AppColors.error,    Icons.cancel),
    };

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: borderColor, width: 2),
        ),
        child: Row(
          children: [
            Icon(icon, size: 22, color: iconColor),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  color: textColor,
                  fontSize: 15,
                  fontWeight: state == AnswerState.idle ? FontWeight.w500 : FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
