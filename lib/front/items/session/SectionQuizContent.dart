import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';
import 'package:open_minds/data/utils/section_parser.dart';
import 'package:open_minds/front/items/Quiz/QuizAnswerOption.dart';

class SectionQuizContent extends StatefulWidget {
  final String content;
  final bool isStarted;
  final Map<int, Set<int>> selections;
  final void Function(int qIdx, int aIdx) onAnswerSelected;
  final int currentQuestionIndex;
  final bool isShowingJustification;
  final bool isQuizFinished;
  final int secondsRemaining;
  final int totalTimeTaken;

  const SectionQuizContent({
    super.key,
    required this.content,
    this.isStarted = false,
    required this.selections,
    required this.onAnswerSelected,
    required this.currentQuestionIndex,
    required this.isShowingJustification,
    required this.isQuizFinished,
    required this.secondsRemaining,
    required this.totalTimeTaken,
  });

  @override
  State<SectionQuizContent> createState() => _SectionQuizContentState();
}

class _SectionQuizContentState extends State<SectionQuizContent> {
  int get _score {
    final questions = SectionParser.parseQuiz(widget.content);
    int score = 0;
    for (int i = 0; i < questions.length; i++) {
      final question = questions[i];
      final userSelections = widget.selections[i] ?? {};
      
      if (userSelections.isEmpty) continue;

      bool isCorrect = true;
      for (int j = 0; j < question.answers.length; j++) {
        final answer = question.answers[j];
        if (answer.isCorrect) {
          if (!userSelections.contains(j)) {
            isCorrect = false;
            break;
          }
        } else {
          if (userSelections.contains(j)) {
            isCorrect = false;
            break;
          }
        }
      }
      if (isCorrect) score++;
    }
    return score;
  }

  @override
  Widget build(BuildContext context) {
    final questions = SectionParser.parseQuiz(widget.content);
    if (questions.isEmpty) return const Center(child: Text("Erreur : Quiz vide."));

    if (widget.isQuizFinished) return _buildResultScreen(questions.length);
    if (!widget.isStarted) return _buildIntro(questions.length);

    final q = questions[widget.currentQuestionIndex];
    final currentSelections = widget.selections[widget.currentQuestionIndex] ?? {};

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Question ${widget.currentQuestionIndex + 1} sur ${questions.length}",
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.sessionDarkBlue),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(color: Colors.red.shade50, borderRadius: BorderRadius.circular(20)),
              child: Row(
                children: [
                  const Icon(Icons.timer_outlined, size: 16, color: Colors.red),
                  const SizedBox(width: 6),
                  Text(
                    "${(widget.secondsRemaining ~/ 60).toString().padLeft(2, '0')}:${(widget.secondsRemaining % 60).toString().padLeft(2, '0')}",
                    style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 32),
        Text(
          q.questionController.text,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: AppColors.sessionDarkBlue),
        ),
        const SizedBox(height: 32),

        ...q.answers.asMap().entries.map((ans) {
          final int idx = ans.key;
          final item = ans.value;

          AnswerState state = AnswerState.idle;
          if (widget.isShowingJustification) {
            if (item.isCorrect) {
              state = AnswerState.correct;
            } else if (currentSelections.contains(idx)) {
              state = AnswerState.incorrect;
            }
          } else if (currentSelections.contains(idx)) {
            state = AnswerState.selected;
          }

          return QuizAnswerOption(
            text: item.controller.text,
            state: state,
            onTap: widget.isShowingJustification ? null : () => widget.onAnswerSelected(widget.currentQuestionIndex, idx),
          );
        }),

        if (widget.isShowingJustification) ...[
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(16)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("JUSTIFICATION", style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.blue)),
                const SizedBox(height: 8),
                Text(q.explanationController.text, style: const TextStyle(fontSize: 14, color: AppColors.sessionDarkBlue)),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildResultScreen(int total) {
    final scoreValue = _score;
    final int percent = ((scoreValue / total) * 100).toInt();
    final bool isSuccess = percent >= 70;

    return Column(
      children: [
        const SizedBox(height: 40),
        Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: 150,
              height: 150,
              child: CircularProgressIndicator(
                value: percent / 100,
                strokeWidth: 12,
                backgroundColor: Colors.grey.shade100,
                color: isSuccess ? Colors.green : Colors.redAccent,
              ),
            ),
            Text("$percent%", style: const TextStyle(fontSize: 42, fontWeight: FontWeight.w900, color: AppColors.sessionDarkBlue)),
          ],
        ),
        const SizedBox(height: 32),
        Text(
          isSuccess ? "Félicitations !" : "À retravailler",
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: AppColors.sessionDarkBlue),
        ),
        Text("$scoreValue bonne réponse${scoreValue > 1 ? 's' : ''} sur $total", style: const TextStyle(fontSize: 16, color: Colors.grey)),
        const SizedBox(height: 48),
        Row(
          children: [
            _buildResultCard("$scoreValue / $total", "bonnes réponses"),
            const SizedBox(width: 16),
            _buildResultCard("${widget.totalTimeTaken} s", "secondes"),
          ],
        ),
        const SizedBox(height: 48),
      ],
    );
  }

  Widget _buildResultCard(String value, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 4))
        ]),
        child: Column(
          children: [
            Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: AppColors.sessionDarkBlue)),
            Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _buildIntro(int questionCount) {
    // Calcul dynamique de la durée : 1min 30s (1.5 min) par question
    final double durationMinutes = questionCount * 1.5;
    final String durationLabel = durationMinutes == durationMinutes.toInt() 
        ? durationMinutes.toInt().toString() 
        : durationMinutes.toStringAsFixed(1);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Quiz d'évaluation", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: AppColors.sessionDarkBlue)),
        const SizedBox(height: 32),
        Row(
          children: [
            _buildStatCard("$questionCount", "Questions"),
            const SizedBox(width: 16),
            _buildStatCard(durationLabel, "Durée max"),
          ],
        ),
        const SizedBox(height: 32),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFF1F1F1))),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("RÈGLES DU JEU", style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Colors.grey, letterSpacing: 1.2)),
              const SizedBox(height: 20),
              _buildRuleRow(Icons.timer_outlined, "Le chrono démarre dès la 1ère question", const Color(0xFFE0E7FF)),
              const SizedBox(height: 16),
              _buildRuleRow(Icons.sync_alt_rounded, "Vous avancez question par question", const Color(0xFFFEF3C7)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(String value, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 4))
        ]),
        child: Column(
          children: [
            Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: AppColors.sessionDarkBlue)),
            Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.sessionGrey)),
          ],
        ),
      ),
    );
  }

  Widget _buildRuleRow(IconData icon, String text, Color iconBg) {
    return Row(
      children: [
        Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(8)), child: Icon(icon, size: 20, color: AppColors.sessionDarkBlue.withOpacity(0.7))),
        const SizedBox(width: 16),
        Expanded(child: Text(text, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.sessionDarkBlue))),
      ],
    );
  }
}
