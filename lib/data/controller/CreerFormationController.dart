import 'dart:io';
import 'package:flutter/material.dart';
import 'package:open_minds/data/api/formateur_service.dart';
import 'package:open_minds/data/api/formation_service.dart';
import 'package:open_minds/data/api/photo_gestion.dart';
import 'package:open_minds/data/models/formateur_data.dart';
import 'package:open_minds/data/models/section_data.dart';
import 'package:open_minds/data/models/session_form_data.dart';
import 'package:open_minds/front/items/common/AppToast.dart';

class CreerFormationController {
  // --- ÉTAT DU FORMULAIRE ---
  final TextEditingController titreController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  String format = 'Hybride (En ligne + Présentiel)';

  // --- IMAGE DE LA FORMATION ---
  File? selectedImage;
  String? imageName;
  String? imageHash;

  // --- LISTES DE DONNÉES ---
  final List<SessionFormData> sessions = [SessionFormData()];
  final List<SectionData> sections = [];

  // --- ÉTAT DU CHARGEMENT / SAUVEGARDE ---
  List<FormateurData> tousLesFormateurs = [];
  bool loadingFormateurs = true;
  String? errorFormateurs;
  bool saving = false;

  void dispose() {
    titreController.dispose();
    descriptionController.dispose();
  }

  // --- LOGIQUE PHOTO ---
  Future<void> choisirImage(VoidCallback onUpdate) async {
    final res = await PhotoGestion.pickImage();
    if (res != null) {
      selectedImage = res['file'];
      imageName = res['name'];
      imageHash = res['hash'];
      onUpdate();
    }
  }

  // --- LOGIQUE FORMATEURS ---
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

  // --- GESTION DES SESSIONS ---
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

  // --- GESTION DES SECTIONS ---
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

  // --- ACTION FINALE : SAUVEGARDE ---
  Future<void> sauvegarder(BuildContext context, VoidCallback onUpdate) async {
    final titre = titreController.text.trim();
    if (titre.isEmpty) {
      AppToast.show(context, 'Le titre de la formation est obligatoire.');
      return;
    }

    if (sessions.isEmpty) {
      AppToast.show(context, 'Veuillez ajouter au moins une session.');
      return;
    }

    saving = true;
    onUpdate();
    
    try {
      // 1. Créer la formation et ses sessions
      final idFormation = await FormationService.creerFormationComplete(
        titre: titre,
        description: descriptionController.text.trim(),
        format: format,
        sessions: sessions,
        sections: sections,
      );

      // 2. Si une image a été sélectionnée, on l'upload maintenant qu'on a l'ID de la formation
      if (selectedImage != null && imageName != null && imageHash != null) {
        bool uploadSuccess = await PhotoGestion.uploadImage(
          file: selectedImage!,
          name: imageName!,
          hash: imageHash!,
          idCourse: idFormation,
        );
        if (!uploadSuccess) {
          if (context.mounted) AppToast.show(context, "Formation créée mais échec de l'upload de l'image.");
        }
      }

      if (context.mounted) {
        AppToast.show(context, 'Formation créée avec succès !', color: Colors.green);
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (context.mounted) {
        AppToast.show(context, "Erreur lors de la sauvegarde : $e");
      }
    } finally {
      saving = false;
      onUpdate();
    }
  }
}
