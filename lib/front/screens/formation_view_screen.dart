import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';
import 'package:open_minds/data/controller/FormationViewController.dart';
import 'package:open_minds/data/models/formation_participant_data.dart';
import 'package:open_minds/data/models/section_data.dart';
import 'package:open_minds/front/items/button/PrimaryButton.dart';
import 'package:open_minds/front/items/navigation/BackHeader.dart';
import 'package:open_minds/front/items/navigation/ChapterTabs.dart';
import 'package:open_minds/front/items/session/SectionQuizContent.dart';
import 'package:open_minds/front/items/session/SectionTextContent.dart';
import 'package:open_minds/front/items/session/SectionVideoContent.dart';

class FormationViewScreen extends StatefulWidget {
  final FormationParticipantData formation;
  final List<SectionData> sections;
  final int initialIndex;
  final bool isSessionQuiz; 
  final int? quizDurationSeconds;

  const FormationViewScreen({
    super.key,
    required this.formation,
    required this.sections,
    this.initialIndex = 0,
    this.isSessionQuiz = false,
    this.quizDurationSeconds,
  });

  @override
  State<FormationViewScreen> createState() => _FormationViewScreenState();
}

class _FormationViewScreenState extends State<FormationViewScreen> {
  late FormationViewController _controller;

  @override
  void initState() {
    super.initState();
    _controller = FormationViewController(
      courseId: widget.formation.id,
      sections: widget.sections,
      initialIndex: widget.initialIndex,
      isSessionQuiz: widget.isSessionQuiz,
      quizDurationSeconds: widget.quizDurationSeconds,
      onStateChanged: () => setState(() {}),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.sections.isEmpty) {
      return const Scaffold(body: Center(child: Text("Aucun contenu disponible.")));
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9FB),
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 16, 0),
              child: BackHeader(
                title: widget.formation.title,
                onBack: (_controller.quizStarted && !_controller.isQuizFinished && widget.isSessionQuiz) 
                    ? null 
                    : () => Navigator.pop(context),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                widget.sections.asMap().entries.map((e) => "< Chapitre ${e.key + 1} - ${e.value.typeLabel} >").join("  "),
                style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.grey.shade400),
              ),
            ),

            const SizedBox(height: 24),

            ChapterTabs(
              sectionCount: widget.sections.length,
              currentIndex: _controller.currentIndex,
              onTabSelected: (index) {
                if (_controller.quizStarted && !_controller.isQuizFinished) return;
                _controller.pageController.animateToPage(index, duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
              },
              labelBuilder: (index) => widget.sections[index].titre,
            ),

            const SizedBox(height: 12),

            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(40), topRight: Radius.circular(40)),
                ),
                clipBehavior: Clip.antiAlias,
                child: PageView.builder(
                  controller: _controller.pageController,
                  onPageChanged: _controller.onPageChanged,
                  itemCount: widget.sections.length,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(24, 32, 24, 120),
                      child: _buildSectionContent(widget.sections[index]),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 40),
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Color(0xFFF1F1F1))),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            primary_button(
              text: _controller.getNextButtonLabel(),
              color: AppColors.sessionBlue,
              isLoading: _controller.isSavingResult,
              onPressed: () {
                bool shouldExit = _controller.nextStep(context);
                if (shouldExit) {
                  if (widget.isSessionQuiz) {
                    Navigator.of(context).popUntil((route) => route.isFirst);
                  } else {
                    Navigator.of(context).pop();
                  }
                }
              },
            ),
            // Un seul bouton à la fin du QCM noté
            if (!_controller.isQuizFinished || !widget.isSessionQuiz) ...[
              if (!_controller.quizStarted || _controller.isQuizFinished) ...[
                const SizedBox(height: 12),
                primary_button(
                  text: _controller.getBackButtonLabel(),
                  color: const Color(0xFFF0852D),
                  onPressed: _controller.previousStep,
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildSectionContent(SectionData section) {
    switch (section.type) {
      case 1: return SectionTextContent(content: section.content);
      case 2: return SectionVideoContent(content: section.content);
      case 3: return SectionQuizContent(
        content: section.content,
        selections: _controller.quizSelections,
        onAnswerSelected: _controller.handleAnswerSelected,
        isStarted: _controller.quizStarted,
        currentQuestionIndex: _controller.currentQuizQuestionIndex,
        isShowingJustification: _controller.isShowingJustification,
        isQuizFinished: _controller.isQuizFinished,
        secondsRemaining: _controller.secondsRemaining,
        totalTimeTaken: _controller.totalTimeTaken,
      );
      default: return const Center(child: Text("Format inconnu"));
    }
  }
}
