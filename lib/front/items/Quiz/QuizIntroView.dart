import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';
import 'package:open_minds/front/items/Quiz/QuizStatCard.dart';
import 'package:open_minds/front/items/Quiz/QuizRuleRow.dart';

class QuizIntroView extends StatelessWidget {
  final int questionCount;

  const QuizIntroView({super.key, required this.questionCount});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Quiz d'évaluation",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w900,
            color: AppColors.sessionDarkBlue,
          ),
        ),
        const SizedBox(height: 32),
        Row(
          children: [
            QuizStatCard(value: "$questionCount", label: "Questions"),
            // La durée max a été retirée à la demande de l'utilisateur
          ],
        ),
        const SizedBox(height: 32),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFF1F1F1)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.02),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "RÈGLES DU JEU",
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  color: Colors.grey.shade500,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 20),
              const QuizRuleRow(
                icon: Icons.timer_outlined,
                text: "Le chrono démarre dès la 1ère question",
                iconBg: Color(0xFFE0E7FF),
              ),
              const SizedBox(height: 16),
              const QuizRuleRow(
                icon: Icons.check_circle_outline_rounded,
                text: "Plusieurs réponses peuvent être correctes",
                iconBg: Color(0xFFDCFCE7),
              ),
              const SizedBox(height: 16),
              const QuizRuleRow(
                icon: Icons.block_flipped,
                text: "Pas de retour en arrière possible",
                iconBg: Color(0xFFFEE2E2),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
