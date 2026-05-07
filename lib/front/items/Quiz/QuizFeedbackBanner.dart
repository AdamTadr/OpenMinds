import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.darts.dart';

enum FeedbackType { correct, incorrect }

class QuizFeedbackBanner extends StatelessWidget {
  final FeedbackType type;
  final String message;

  const QuizFeedbackBanner({
    super.key,
    required this.type,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    final bool isCorrect = type == FeedbackType.correct;
    final Color bgColor     = isCorrect ? const Color(0xFFF0FFF4) : const Color(0xFFFFF0F0);
    final Color borderColor = isCorrect ? AppColors.success : AppColors.error;
    final Color textColor   = isCorrect ? AppColors.success : AppColors.error;
    final IconData icon     = isCorrect ? Icons.check_circle_outline : Icons.highlight_off;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: borderColor.withOpacity(0.4), width: 1),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: textColor),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                color: textColor,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
