import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.darts.dart';

enum FormationStatus { termine, enCours, nouveau }

class StatusBadge extends StatelessWidget {
  final FormationStatus status;

  const StatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final (String label, Color bg, Color textColor) = switch (status) {
      FormationStatus.termine  => ('TERMINÉ',   const Color(0xFFE8F5E9), AppColors.success),
      FormationStatus.enCours  => ('EN COURS',  AppColors.primaryLight,  AppColors.primary),
      FormationStatus.nouveau  => ('NOUVEAU',   AppColors.secondaryLight, AppColors.secondary),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: textColor,
          fontSize: 10,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
