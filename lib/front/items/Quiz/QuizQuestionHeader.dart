import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';

class QuizQuestionHeader extends StatelessWidget {
  final int currentIndex;
  final int totalQuestions;
  final String questionText;

  const QuizQuestionHeader({
    super.key,
    required this.currentIndex,
    required this.totalQuestions,
    required this.questionText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Question ${currentIndex + 1} sur $totalQuestions",
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w800,
            color: AppColors.primary,
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          questionText,
          style: const TextStyle(
            fontWeight: FontWeight.w800,
            fontSize: 17,
            color: AppColors.sessionDarkBlue,
          ),
        ),
      ],
    );
  }
}
