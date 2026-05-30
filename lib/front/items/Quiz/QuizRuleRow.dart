import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';

class QuizRuleRow extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color iconBg;

  const QuizRuleRow({
    super.key,
    required this.icon,
    required this.text,
    required this.iconBg,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: iconBg,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 20, color: AppColors.sessionDarkBlue.withOpacity(0.7)),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.sessionDarkBlue,
            ),
          ),
        ),
      ],
    );
  }
}
