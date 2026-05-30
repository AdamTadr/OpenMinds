import 'package:flutter/material.dart';
import 'package:open_minds/data/api/formation_service.dart';
import 'package:open_minds/data/api/session_api.dart';
import 'package:open_minds/data/models/formation_participant_data.dart';
import 'package:open_minds/data/models/section_data.dart';
import 'package:open_minds/data/utils/section_parser.dart';
import 'package:open_minds/front/screens/formation_view_screen.dart';
import 'package:open_minds/front/items/common/AppToast.dart';
import 'package:open_minds/color/AppColors.dart';

class JoinSessionViewController {
  final String sessionId;
  final int courseId;
  final String courseTitle;
  final String date;
  final bool isOnline;
  final VoidCallback onStateChanged;

  bool isLoading = true;
  bool isValidating = false;
  bool isSigned = false;
  List<SectionData> sections = [];
  int quizIndex = -1;
  int questionCount = 0;
  int durationSeconds = 0;

  JoinSessionViewController({
    required this.sessionId,
    required this.courseId,
    required this.courseTitle,
    required this.date,
    required this.isOnline,
    required this.onStateChanged,
  });

  Future<void> init() async {
    try {
      sections = await FormationService.getSections(courseId);
      
      quizIndex = -1; 
      for (int i = 0; i < sections.length; i++) {
        final s = sections[i];
        if (s.type == 3) {
          if (quizIndex == -1) {
            quizIndex = i;
            final questions = SectionParser.parseQuiz(s.content);
            questionCount = questions.length;
            durationSeconds = questionCount * 90;
          }
        }
      }
    } catch (e) {
      debugPrint("💥 [JOIN SESSION] Erreur init: $e");
    } finally {
      isLoading = false;
      onStateChanged();
    }
  }

  void updateSignature(bool signed) {
    isSigned = signed;
    onStateChanged();
  }

  bool get shouldShowEvaluationInfo => isOnline;

  Future<void> validate(BuildContext context) async {
    if (!isSigned) {
      AppToast.show(context, "Veuillez signer pour valider votre présence.", color: AppColors.error);
      return;
    }

    isValidating = true;
    onStateChanged();

    try {
      // 1. Appel API pour enregistrer l'émargement (Presence)
      debugPrint("📡 [PRESENCE] Enregistrement signature pour session: $sessionId");
      final bool signSuccess = await SessionApi.signPresence(sessionId);

      if (!signSuccess) {
        if (context.mounted) AppToast.show(context, "Erreur lors de l'enregistrement de la présence.", color: AppColors.error);
        return;
      }

      // 2. Si Online + Quiz présent -> Lancer le Quiz
      if (isOnline && quizIndex != -1 && questionCount > 0) {
        final check = await FormationService.checkEvaluationStatus(courseId);
        if (check['success'] == true && check['already_done'] == true) {
          if (context.mounted) AppToast.show(context, check['message'] ?? "Déjà validé.", color: AppColors.error);
          return;
        }

        if (context.mounted) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => FormationViewScreen(
                formation: FormationParticipantData(
                  id: courseId,
                  title: courseTitle,
                  description: "",
                  beginingDate: date,
                  endDate: date,
                  validated: false,
                ),
                sections: sections,
                initialIndex: quizIndex,
                isSessionQuiz: true,
                quizDurationSeconds: durationSeconds,
              ),
            ),
          );
        }
      } else {
        // 3. Sinon simple validation de présence (Présentiel ou pas de Quiz)
        if (context.mounted) {
          AppToast.show(context, "Présence validée avec succès.", color: AppColors.success);
          Navigator.pop(context);
        }
      }
    } catch (e) {
      debugPrint("🚨 [JOIN SESSION] Erreur: $e");
    } finally {
      isValidating = false;
      onStateChanged();
    }
  }
}
