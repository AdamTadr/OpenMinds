import 'package:flutter/material.dart';
import 'package:open_minds/data/controller/CreerFormationController.dart';
import 'package:open_minds/front/items/card/SessionFormCard.dart';

class SessionsFormList extends StatelessWidget {
  final CreerFormationController controller;
  final VoidCallback onRefresh;

  const SessionsFormList({
    super.key,
    required this.controller,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(controller.sessions.length, (i) {
        final session = controller.sessions[i];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: SessionFormCard(
            index: i,
            session: session,
            disponibles: controller.disponiblesPour(session),
            loadingFormateurs: controller.loadingFormateurs,
            errorFormateurs: controller.errorFormateurs,
            onRetryFormateurs: () => controller.loadFormateurs(onRefresh),
            onAjouter: (f) => controller.ajouterFormateur(session, f, onRefresh),
            onRetirer: (f) => controller.retirerFormateur(session, f, onRefresh),
            onDelete: controller.sessions.length > 1 
                ? () => controller.supprimerSession(i, onRefresh) 
                : null,
            onChanged: onRefresh,
          ),
        );
      }),
    );
  }
}
