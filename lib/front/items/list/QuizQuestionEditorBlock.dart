import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';
import 'package:open_minds/data/models/quiz_editor_models.dart';
import 'package:open_minds/front/items/text/UpperLabel.dart';
import 'package:open_minds/front/items/text/FieldLabel.dart';
import 'package:open_minds/front/items/form/InputField.dart';
import 'package:open_minds/front/items/card/CustomCard.dart';

class QuizQuestionEditorBlock extends StatelessWidget {
  final QuizQuestionBlock question;
  final int index;
  final bool showDelete;
  final VoidCallback onDelete;
  final VoidCallback onAddAnswer;
  final Function(int) onDeleteAnswer;
  final VoidCallback onStateChanged;

  const QuizQuestionEditorBlock({
    super.key,
    required this.question,
    required this.index,
    required this.showDelete,
    required this.onDelete,
    required this.onAddAnswer,
    required this.onDeleteAnswer,
    required this.onStateChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            UpperLabel("QUESTION #${index + 1}"),
            if (showDelete)
              IconButton(
                icon: const Icon(Icons.delete_outline, size: 18, color: AppColors.error),
                onPressed: onDelete,
              ),
          ],
        ),
        const SizedBox(height: 12),
        const FieldLabel('Intitulé de la question'),
        const SizedBox(height: 8),
        InputField(
          controller: question.questionController,
          hint: "Rédigez votre question ici...",
          maxLines: 2,
        ),
        const SizedBox(height: 20),
        const FieldLabel('Réponses (Cochez les bonnes réponses)'),
        const SizedBox(height: 8),
        CustomCard(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              ...List.generate(question.answers.length, (aIdx) {
                final a = question.answers[aIdx];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      Checkbox(
                        value: a.isCorrect,
                        activeColor: AppColors.primary,
                        onChanged: (val) {
                          a.isCorrect = val ?? false;
                          onStateChanged();
                        },
                      ),
                      Expanded(
                        child: InputField(
                          controller: a.controller,
                          hint: "Saisir la réponse ${aIdx + 1}",
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        icon: const Icon(Icons.close, size: 18, color: AppColors.error),
                        onPressed: () => onDeleteAnswer(aIdx),
                      ),
                    ],
                  ),
                );
              }),
              TextButton.icon(
                onPressed: onAddAnswer,
                icon: const Icon(Icons.add, size: 20),
                label: const Text("Ajouter une réponse"),
                style: TextButton.styleFrom(foregroundColor: AppColors.primary),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const FieldLabel('Explication (affichée après la réponse)'),
        const SizedBox(height: 8),
        InputField(
          controller: question.explanationController,
          hint: "Expliquez pourquoi ces choix sont corrects...",
          maxLines: 2,
        ),
        const SizedBox(height: 32),
      ],
    );
  }
}
