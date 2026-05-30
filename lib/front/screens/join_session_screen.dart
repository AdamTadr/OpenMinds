import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';
import 'package:open_minds/data/controller/JoinSessionViewController.dart';
import 'package:open_minds/front/items/button/PrimaryButton.dart';
import 'package:open_minds/front/items/navigation/BackHeader.dart';
import 'package:open_minds/front/items/session/SignaturePad.dart';
import 'package:open_minds/front/items/session/SessionQuizStats.dart';

class JoinSessionScreen extends StatefulWidget {
  final String sessionId;
  final int courseId;
  final String courseTitle;
  final String date;
  final bool isOnline;

  const JoinSessionScreen({
    super.key,
    required this.sessionId,
    required this.courseId,
    required this.courseTitle,
    required this.date,
    required this.isOnline,
  });

  @override
  State<JoinSessionScreen> createState() => _JoinSessionScreenState();
}

class _JoinSessionScreenState extends State<JoinSessionScreen> {
  late JoinSessionViewController _controller;

  @override
  void initState() {
    super.initState();
    _controller = JoinSessionViewController(
      sessionId: widget.sessionId,
      courseId: widget.courseId,
      courseTitle: widget.courseTitle,
      date: widget.date,
      isOnline: widget.isOnline,
      onStateChanged: () => setState(() {}),
    );
    _controller.init();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F7F5),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: BackHeader(
                title: "Validation de présence",
                onBack: () => Navigator.pop(context),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 12),
                    const Text(
                      "1. Signature",
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: AppColors.sessionDarkBlue),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "Veuillez signer ci-dessous pour confirmer votre participation à la session \"${widget.courseTitle}\" du ${widget.date}.",
                      style: const TextStyle(fontSize: 15, color: Color(0xFF6B7280), height: 1.5, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 24),
                    SignaturePad(
                      onSignedChange: _controller.updateSignature,
                    ),
                    
                    if (_controller.shouldShowEvaluationInfo) ...[
                      const SizedBox(height: 40),
                      const Text(
                        "2. Évaluation des acquis",
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: AppColors.sessionDarkBlue),
                      ),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: const Color(0xFFF1F1F1)),
                        ),
                        child: Column(
                          children: [
                            const Text(
                              "Une fois votre signature apposée, vous devrez passer le QCM final. Attention, une seule tentative est autorisée et le temps est limité.",
                              style: TextStyle(fontSize: 14, color: Color(0xFF6B7280), height: 1.6, fontWeight: FontWeight.w500),
                            ),
                            const SizedBox(height: 24),
                            if (_controller.isLoading)
                              const Center(child: CircularProgressIndicator(color: AppColors.sessionBlue))
                            else if (_controller.quizIndex != -1)
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  SessionQuizStatItem(value: "${_controller.questionCount}", label: "QUESTIONS"),
                                  const SessionQuizStatDivider(),
                                  SessionQuizStatItem(value: "${_controller.durationSeconds ~/ 60}m", label: "TEMPS"),
                                  const SessionQuizStatDivider(),
                                  const SessionQuizStatItem(value: "70%", label: "MINIMUM", highlight: true),
                                ],
                              )
                            else
                              const Text("Aucun QCM requis pour cette session.", style: TextStyle(color: Colors.grey, fontSize: 13)),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
              child: primary_button(
                text: (_controller.isOnline && _controller.quizIndex != -1) 
                    ? "Signer et accéder au QCM" 
                    : "Valider ma présence",
                isLoading: _controller.isValidating,
                color: _controller.isSigned ? AppColors.sessionBlue : Colors.grey.shade400,
                onPressed: _controller.isSigned ? () => _controller.validate(context) : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
