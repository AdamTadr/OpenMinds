import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';
import 'package:open_minds/front/items/Quiz/QuizStatCard.dart';
import 'package:open_minds/data/models/quiz_editor_models.dart';

class QuizResultView extends StatelessWidget {
  final List<QuizQuestionBlock> questions;
  final Map<int, Set<int>> selections;
  final int totalTimeTaken;

  const QuizResultView({
    super.key,
    required this.questions,
    required this.selections,
    required this.totalTimeTaken,
  });

  @override
  Widget build(BuildContext context) {
    int correctCount = 0;
    for (int i = 0; i < questions.length; i++) {
      final q = questions[i];
      final sel = selections[i] ?? {};
      
      // Typage explicite pour éviter l'erreur "dynamic is not a subtype of MapEntry"
      final correctIndices = q.answers.asMap().entries
          .where((MapEntry<int, QuizAnswer> e) => e.value.isCorrect)
          .map((MapEntry<int, QuizAnswer> e) => e.key)
          .toSet();
      
      if (sel.length == correctIndices.length && sel.containsAll(correctIndices)) {
        correctCount++;
      }
    }

    final percentage = questions.isEmpty ? 0 : ((correctCount / questions.length) * 100).round();
    final isSuccess = percentage >= 70;

    return Column(
      children: [
        const SizedBox(height: 20),
        Container(
          width: 140,
          height: 140,
          decoration: const BoxDecoration(
            color: Color(0xFFEAF5E9),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Text(
            "$percentage%",
            style: const TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.w500,
              color: Color(0xFF1B3B36),
            ),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          isSuccess ? "Réussi !" : "À retravailler",
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w900,
            color: AppColors.sessionDarkBlue,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          "$correctCount bonne${correctCount > 1 ? 's' : ''} réponse${correctCount > 1 ? 's' : ''} sur ${questions.length}",
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.sessionGrey,
          ),
        ),
        const SizedBox(height: 32),
        Row(
          children: [
            QuizStatCard(value: "$correctCount / ${questions.length}", label: "bonnes réponses"),
            const SizedBox(width: 16),
            QuizStatCard(value: "${totalTimeTaken} s", label: "secondes"),
          ],
        ),
      ],
    );
  }
}
