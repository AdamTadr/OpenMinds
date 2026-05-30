import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';

class QuizJustificationCard extends StatelessWidget {
  final String text;

  const QuizJustificationCard({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.sessionLightGrey,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "JUSTIFICATION",
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.2,
              color: AppColors.sessionGrey,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            text,
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.sessionDarkBlue,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
