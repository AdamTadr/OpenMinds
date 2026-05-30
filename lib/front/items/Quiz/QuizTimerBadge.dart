import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';

class QuizTimerBadge extends StatelessWidget {
  final int secondsRemaining;

  const QuizTimerBadge({super.key, required this.secondsRemaining});

  @override
  Widget build(BuildContext context) {
    final minutes = (secondsRemaining / 60).floor();
    final seconds = secondsRemaining % 60;
    final timeStr = "${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}";

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.error.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.timer_outlined, size: 16, color: AppColors.error),
          const SizedBox(width: 6),
          Text(
            timeStr,
            style: const TextStyle(
              color: AppColors.error,
              fontWeight: FontWeight.w800,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}
