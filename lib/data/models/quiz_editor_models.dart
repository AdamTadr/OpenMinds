import 'package:flutter/material.dart';

class QuizAnswer {
  final TextEditingController controller = TextEditingController();
  bool isCorrect = false;

  void dispose() {
    controller.dispose();
  }
}

class QuizQuestionBlock {
  final TextEditingController questionController = TextEditingController();
  final TextEditingController explanationController = TextEditingController();
  final List<QuizAnswer> answers = [];

  QuizQuestionBlock() {
    answers.add(QuizAnswer());
  }

  void dispose() {
    questionController.dispose();
    explanationController.dispose();
    for (var a in answers) {
      a.dispose();
    }
  }
}
