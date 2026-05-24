import 'package:flutter/material.dart';
import 'package:open_minds/data/controller/SectionEditorController.dart';
import 'package:open_minds/data/models/quiz_editor_models.dart';
import 'package:open_minds/front/items/list/QuizQuestionEditorBlock.dart';
import 'package:open_minds/front/items/button/DashedButton.dart';

class QuizEditorView extends StatelessWidget {
  final SectionEditorController controller;
  final VoidCallback onStateChanged;

  const QuizEditorView({
    super.key,
    required this.controller,
    required this.onStateChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ...controller.quizQuestions.asMap().entries.map((entry) => QuizQuestionEditorBlock(
          question: entry.value,
          index: entry.key,
          showDelete: controller.quizQuestions.length > 1,
          onDelete: () {
            controller.quizQuestions.removeAt(entry.key);
            onStateChanged();
          },
          onAddAnswer: () {
            entry.value.answers.add(QuizAnswer());
            onStateChanged();
          },
          onDeleteAnswer: (aIdx) {
            entry.value.answers.removeAt(aIdx);
            onStateChanged();
          },
          onStateChanged: onStateChanged,
        )),
        DashedButton(
          label: "+ Ajouter une nouvelle question",
          onTap: () {
            controller.quizQuestions.add(QuizQuestionBlock());
            onStateChanged();
          },
        ),
      ],
    );
  }
}
