import 'dart:io';
import 'package:flutter/material.dart';
import 'package:open_minds/data/api/formateur_service.dart';
import 'package:open_minds/data/api/formation_service.dart';
import 'package:open_minds/data/api/catalogue_service.dart';
import 'package:open_minds/data/api/photo_api.dart';
import 'package:open_minds/data/utils/image_utils.dart';
import 'package:open_minds/data/models/formateur_data.dart';
import 'package:open_minds/data/models/section_data.dart';
import 'package:open_minds/data/models/session_form_data.dart';
import 'package:open_minds/data/models/catalogue_formation_data.dart';
import 'package:open_minds/front/items/common/AppToast.dart';
import 'package:open_minds/front/screens/main_navigation_shell.dart';

class CreerFormationController {
  final TextEditingController titreController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  String format = 'Hybride (En ligne + Présentiel)';

  File? selectedImage;
  String? imageName;
  String? imageHash;
  String? existingImageUrl;

  List<SessionFormData> sessions = [SessionFormData()];
  List<SectionData> sections = [];

  List<FormateurData> tousLesFormateurs = [];
  bool loadingFormateurs = true;
  String? errorFormateurs;
  bool saving = false;
  bool loadingData = false;

  int? editingFormationId;

  void dispose() {
    titreController.dispose();
    descriptionController.dispose();
  }

  Future<void> initForEdit(CatalogueFormationData formation, VoidCallback onUpdate) async {
    editingFormationId = formation.id;
    titreController.text = formation.title;
    descriptionController.text = formation.description;
    existingImageUrl = formation.imagePath;
    
    loadingData = true;
    onUpdate();

    try {
      final existingSessions = await CatalogueService.getSessionsForCourse(formation.id);
      sessions = existingSessions.map((s) => SessionFormData(
        beginingDate: DateTime.tryParse(s.rawBeginDate) ?? DateTime.now(),
        endDate: DateTime.tryParse(s.rawEndDate) ?? DateTime.now(),
        startTime: s.rawStartTime.length >= 5 ? s.rawStartTime.substring(0, 5) : '09:00',
        endTime: s.rawEndTime.length >= 5 ? s.rawEndTime.substring(0, 5) : '17:00',
        place: s.place,
        isOnline: s.isOnline,
        maxPlaces: s.total,
      )).toList();

      if (sessions.isEmpty) sessions.add(SessionFormData());

      if (sessions.every((s) => s.isOnline)) {
        format = 'En ligne';
      } else if (sessions.every((s) => !s.isOnline)) {
        format = 'Présentiel';
      } else {
        format = 'Hybride (En ligne + Présentiel)';
      }

      sections = await FormationService.getSections(formation.id);
      
    } catch (e) {
      print("Error loading data for edit: $e");
    } finally {
      loadingData = false;
      onUpdate();
    }
  }

  Future<void> choisirImage(VoidCallback onUpdate) async {
    final res = await ImageUtils.pickImage();
    if (res != null) {
      selectedImage = res['file'];
      imageName = res['name'];
      imageHash = res['hash'];
      existingImageUrl = null;
      onUpdate();
    }
  }

  Future<void> loadFormateurs(VoidCallback onUpdate) async {
    loadingFormateurs = true;
    errorFormateurs = null;
    onUpdate();
    try {
      tousLesFormateurs = await FormateurService.getFormateurs();
      loadingFormateurs = false;
    } catch (e) {
      errorFormateurs = e.toString();
      loadingFormateurs = false;
    }
    onUpdate();
  }

  List<FormateurData> disponiblesPour(SessionFormData session) {
    final assignesIds = session.formateursAssignes.map((f) => f.id).toSet();
    return tousLesFormateurs.where((f) => !assignesIds.contains(f.id)).toList();
  }

  void ajouterFormateur(SessionFormData session, FormateurData f, VoidCallback onUpdate) {
    session.formateursAssignes.add(f);
    onUpdate();
  }

  void retirerFormateur(SessionFormData session, FormateurData f, VoidCallback onUpdate) {
    session.formateursAssignes.remove(f);
    onUpdate();
  }

  void ajouterSession(VoidCallback onUpdate) {
    sessions.add(SessionFormData());
    onUpdate();
  }

  void supprimerSession(int index, VoidCallback onUpdate) {
    if (sessions.length > 1) {
      sessions.removeAt(index);
      onUpdate();
    }
  }

  void ajouterSection(SectionData section, VoidCallback onUpdate) {
    sections.add(section);
    onUpdate();
  }

  void updateSection(int index, SectionData section, VoidCallback onUpdate) {
    if (index >= 0 && index < sections.length) {
      sections[index] = section;
      onUpdate();
    }
  }

  void supprimerSection(int index, VoidCallback onUpdate) {
    if (index >= 0 && index < sections.length) {
      sections.removeAt(index);
      onUpdate();
    }
  }

  Future<void> sauvegarder(BuildContext context, VoidCallback onUpdate) async {
    final titre = titreController.text.trim();
    if (titre.isEmpty) {
      AppToast.show(context, 'Le titre est obligatoire.');
      return;
    }

    saving = true;
    onUpdate();
    
    try {
      int idFormation;
      if (editingFormationId != null) {
        await FormationService.modifierFormationComplete(
          idFormation: editingFormationId!,
          titre: titre,
          description: descriptionController.text.trim(),
          format: format,
          sessions: sessions,
          sections: sections,
        );
        idFormation = editingFormationId!;
      } else {
        idFormation = await FormationService.creerFormationComplete(
          titre: titre,
          description: descriptionController.text.trim(),
          format: format,
          sessions: sessions,
          sections: sections,
        );
      }

      if (selectedImage != null && imageName != null) {
        final String uniqueName = "img_${DateTime.now().millisecondsSinceEpoch}_$imageName";
        await PhotoApi.uploadCourseImage(
          file: selectedImage!,
          name: uniqueName,
          hash: imageHash ?? "",
          idCourse: idFormation,
        );
      }

      if (context.mounted) {
        AppToast.show(context, editingFormationId != null ? 'Formation modifiée !' : 'Formation créée !', color: Colors.green);
        Navigator.pop(context);
        final shell = MainNavigationShell.of(context);
        shell?.refreshAll();
      }
    } catch (e) {
      if (context.mounted) AppToast.show(context, "Erreur : $e");
    } finally {
      saving = false;
      onUpdate();
    }
  }
}
