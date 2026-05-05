import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.darts.dart';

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
    final (Color borderColor, Color bgColor, Color textColor, Color iconColor, IconData? icon) =
    switch (state) {
      AnswerState.idle     => (AppColors.border,   AppColors.white,                AppColors.textPrimary,   Colors.transparent, null),
      AnswerState.selected => (AppColors.error,    const Color(0xFFFFF0F0),        AppColors.error,          AppColors.error,    Icons.radio_button_checked),
      AnswerState.correct  => (AppColors.success,  const Color(0xFFF0FFF4),        AppColors.success,        AppColors.success,  Icons.check_circle),
      AnswerState.incorrect=> (AppColors.error,    const Color(0xFFFFF0F0),        AppColors.error,          AppColors.error,    Icons.cancel),
    };

    return GestureDetector(
      onTap: state == AnswerState.idle ? onTap : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: borderColor, width: 1.5),
        ),
        child: Row(
          children: [
            // Icône radio / check / cross
            Icon(
              icon ?? Icons.radio_button_unchecked,
              size: 18,
              color: state == AnswerState.idle ? AppColors.textHint : iconColor,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  color: textColor,
                  fontSize: 13,
                  fontWeight: state == AnswerState.idle
                      ? FontWeight.w400
                      : FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}