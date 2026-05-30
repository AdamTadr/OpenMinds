import 'package:flutter/material.dart';
import 'package:open_minds/data/api/group_api.dart';
import 'package:open_minds/data/models/group_data.dart';
import 'package:open_minds/data/models/user.dart';
import 'package:open_minds/front/items/common/AppToast.dart';
import '../../front/screens/etat_formations.dart';

class JoinGroupController {
  // 1. Récupération des groupes via l'API
  static Future<List<GroupData>> getAvailableGroups() async {
    return await GroupApi.fetchGroups();
  }

  // 2. Validation et enregistrement du groupe sélectionné
  static Future<void> handleJoinGroup(BuildContext context, GroupData? selectedGroup) async {
    if (selectedGroup == null) {
      AppToast.show(context, "Veuillez sélectionner un groupe.");
      return;
    }

    if (User.currentUser == null) {
      AppToast.show(context, "Erreur: Utilisateur non connecté.");
      return;
    }

    bool success = await GroupApi.joinGroup(User.currentUser!.id, selectedGroup.id);

    if (success) {
      // Mise à jour locale de l'utilisateur via copyWith car les champs sont final
      User.currentUser = User.currentUser!.copyWith(idGroup: selectedGroup.id);
      
      if (!context.mounted) return;
      
      // Redirection vers l'écran principal
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const EtatFormationsScreen()),
        (route) => false, // Supprime tout l'historique de navigation
      );
    } else {
      if (!context.mounted) return;
      AppToast.show(context, "Erreur lors de la tentative de rejoindre le groupe.");
    }
  }
}
