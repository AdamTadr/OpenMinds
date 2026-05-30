import 'dart:async';
import 'package:flutter/material.dart';
import 'package:open_minds/data/api/formation_service.dart';
import 'package:open_minds/data/models/section_data.dart';
import 'package:open_minds/data/utils/section_parser.dart';

class FormationViewController {
  final int courseId;
  final List<SectionData> sections;
  final int? quizDurationSeconds;
  final bool isSessionQuiz;
  final VoidCallback onStateChanged;

  late PageController pageController;
  int currentIndex = 0;

  final Map<int, Set<int>> quizSelections = {};
  bool quizStarted = false;
  int currentQuizQuestionIndex = 0;
  bool isShowingJustification = false;
  bool isQuizFinished = false;
  bool isSavingResult = false;
  String? serverErrorMessage;

  Timer? _timer;
  late int secondsRemaining;
  int totalTimeTaken = 0;
  late int quizTotalTime;

  FormationViewController({
    required this.courseId,
    required this.sections,
    required int initialIndex,
    required this.onStateChanged,
    this.quizDurationSeconds,
    this.isSessionQuiz = false,
  }) {
    debugPrint("🚀 [CONTROLLER INIT] CourseID: $courseId, Nb Sections: ${sections.length}");
    currentIndex = initialIndex;
    pageController = PageController(initialPage: currentIndex);
    _calculateTime();
  }

  void _calculateTime() {
    // SÉCURITÉ : Empêche le crash si la liste est vide
    if (sections.isEmpty) {
      debugPrint("⚠️ [WARNING] _calculateTime: Aucune section disponible.");
      quizTotalTime = 0;
      secondsRemaining = 0;
      return;
    }

    if (currentIndex < 0 || currentIndex >= sections.length) {
      quizTotalTime = 0;
      secondsRemaining = 0;
      return;
    }

    final currentSection = sections[currentIndex];
    if (currentSection.type == 3) {
      final questions = SectionParser.parseQuiz(currentSection.content);
      quizTotalTime = questions.length * 90;
      if (quizTotalTime == 0) quizTotalTime = 90; 
    } else {
      quizTotalTime = 15 * 60; 
    }
    secondsRemaining = quizTotalTime;
  }

  void dispose() {
    _timer?.cancel();
    pageController.dispose();
  }

  void startTimer() {
    if (sections.isEmpty) return;
    _timer?.cancel();
    _calculateTime();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (secondsRemaining > 0) {
        secondsRemaining--;
        onStateChanged();
      } else {
        finishQuiz();
      }
    });
  }

  Future<void> finishQuiz() async {
    if (isQuizFinished || sections.isEmpty) return;
    _timer?.cancel();
    totalTimeTaken = quizTotalTime - secondsRemaining;
    isQuizFinished = true;
    onStateChanged();

    if (isSessionQuiz) {
      await _saveResult();
    }
  }

  Future<void> _saveResult() async {
    if (sections.isEmpty) return;
    isSavingResult = true;
    serverErrorMessage = null;
    onStateChanged();

    try {
      final quizSection = sections.firstWhere((s) => s.type == 3, orElse: () => sections[currentIndex]);
      final questions = SectionParser.parseQuiz(quizSection.content);
      
      int score = 0;
      for (int i = 0; i < questions.length; i++) {
        final question = questions[i];
        final userSelections = quizSelections[i] ?? {};
        final correctIndices = question.answers.asMap().entries.where((e) => e.value.isCorrect).map((e) => e.key).toSet();
        if (userSelections.length == correctIndices.length && userSelections.containsAll(correctIndices)) {
          score++;
        }
      }

      final double percent = score / questions.length;
      final bool isCounted = percent >= 0.7;

      final result = await FormationService.saveSessionEvaluation(
        courseId: courseId,
        score: score,
        outOf: questions.length,
        isCounted: isCounted,
      );

      if (result['success'] != true) {
        serverErrorMessage = result['message'] ?? "Erreur lors de l'enregistrement";
      }
    } catch (e) {
      serverErrorMessage = "Erreur de communication.";
    } finally {
      isSavingResult = false;
      onStateChanged();
    }
  }

  void onPageChanged(int index) {
    currentIndex = index;
    if (sections.isEmpty) return;
    if (sections[index].type != 3) {
      quizStarted = false;
      isQuizFinished = false;
      _timer?.cancel();
    } else {
      _calculateTime();
    }
    onStateChanged();
  }

  void handleAnswerSelected(int qIdx, int aIdx) {
    if (isShowingJustification) return;
    final selections = quizSelections[qIdx] ?? {};
    if (selections.contains(aIdx)) {
      selections.remove(aIdx);
    } else {
      selections.add(aIdx);
    }
    quizSelections[qIdx] = selections;
    onStateChanged();
  }

  bool nextStep(BuildContext context) {
    if (sections.isEmpty) return true;
    final currentSection = sections[currentIndex];

    if (currentSection.type == 3) {
      if (isQuizFinished) return true; 

      if (!quizStarted) {
        quizStarted = true;
        currentQuizQuestionIndex = 0;
        isShowingJustification = false;
        quizSelections.clear();
        startTimer();
        onStateChanged();
        return false;
      }

      final questions = SectionParser.parseQuiz(currentSection.content);
      if (!isShowingJustification) {
        if (quizSelections[currentQuizQuestionIndex]?.isNotEmpty ?? false) {
          isShowingJustification = true;
          onStateChanged();
        } else {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Veuillez sélectionner au moins une réponse")));
        }
      } else {
        if (currentQuizQuestionIndex < questions.length - 1) {
          currentQuizQuestionIndex++;
          isShowingJustification = false;
          onStateChanged();
        } else {
          finishQuiz();
        }
      }
      return false;
    }

    if (currentIndex < sections.length - 1) {
      pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
      return false;
    } else {
      return true;
    }
  }

  void previousStep() {
    if (isQuizFinished || sections.isEmpty) return; 
    if (currentIndex > 0) {
      pageController.previousPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    }
  }

  String getNextButtonLabel() {
    if (sections.isEmpty) return "Quitter";
    final currentSection = sections[currentIndex];
    if (currentSection.type == 3) {
      if (isQuizFinished) return isSessionQuiz ? "Quitter le QCM" : "Continuer la formation";
      if (!quizStarted) return "Commencer l'évaluation →";
      return isShowingJustification ? "Question suivante →" : "Valider la réponse";
    }
    if (currentIndex == sections.length - 1) return "Terminer la formation";
    return "Suivant →";
  }

  String getBackButtonLabel() {
    if (isQuizFinished) return "Recommencer le quiz";
    if (currentIndex == 0) return "Quitter";
    return "Retour ←";
  }
}
