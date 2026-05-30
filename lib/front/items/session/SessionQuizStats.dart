import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';

class SessionQuizStatItem extends StatelessWidget {
  final String value;
  final String label;
  final bool highlight;

  const SessionQuizStatItem({
    super.key,
    required this.value,
    required this.label,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: highlight ? AppColors.sessionBlue : AppColors.sessionDarkBlue,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w800,
              color: Color(0xFF9CA3AF),
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
}

class SessionQuizStatDivider extends StatelessWidget {
  const SessionQuizStatDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 30,
      width: 1,
      color: const Color(0xFFF1F1F1),
    );
  }
}
