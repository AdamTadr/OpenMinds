import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.darts.dart';

class QuizResultCard extends StatelessWidget {
  final int correctAnswers;
  final int totalQuestions;
  final int durationSeconds;
  final VoidCallback onReturnToMenu;

  const QuizResultCard({
    super.key,
    required this.correctAnswers,
    required this.totalQuestions,
    required this.durationSeconds,
    required this.onReturnToMenu,
  });

  int get _percentage => ((correctAnswers / totalQuestions) * 100).round();

  bool get _isPassing => _percentage >= 70;

  String get _resultLabel => _isPassing ? 'Bravo !' : 'À retravailler';

  String get _resultSubtitle =>
      '$correctAnswers bonne${correctAnswers > 1 ? 's' : ''} réponse${correctAnswers > 1 ? 's' : ''} sur $totalQuestions';

  Color get _scoreColor => _isPassing ? AppColors.success : AppColors.secondary;
  Color get _scoreBgColor =>
      _isPassing ? const Color(0xFFF0FFF4) : AppColors.secondaryLight;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Cercle de score
        Container(
          width: 110,
          height: 110,
          decoration: BoxDecoration(
            color: _scoreBgColor,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              '$_percentage%',
              style: TextStyle(
                color: _scoreColor,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Label résultat
        Text(
          _resultLabel,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          _resultSubtitle,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 24),

        // Stats bonnes réponses / secondes
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _StatBox(
              value: '$correctAnswers / $totalQuestions',
              label: 'bonnes réponses',
            ),
            const SizedBox(width: 12),
            _StatBox(
              value: '${durationSeconds} s',
              label: 'secondes',
            ),
          ],
        ),
        const SizedBox(height: 32),

        // Bouton retour
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: onReturnToMenu,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 0,
              ),
              child: const Text(
                'Retourner au menu',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _StatBox extends StatelessWidget {
  final String value;
  final String label;

  const _StatBox({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}