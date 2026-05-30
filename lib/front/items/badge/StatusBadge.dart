import 'package:flutter/material.dart';
import 'package:open_minds/data/models/formation_status.dart';

class StatusBadge extends StatelessWidget {
  final FormationStatus status;

  const StatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final (String label, Color bg, Color textColor) = switch (status) {
      FormationStatus.termine  => ('TERMINÉ',  const Color(0xFFDCFCE7), const Color(0xFF166534)),
      FormationStatus.en_cours => ('EN COURS', const Color(0xFFFEF3C7), const Color(0xFF92400E)),
      FormationStatus.nouveau  => ('NOUVEAU',  const Color(0xFFF3E8FF), const Color(0xFF6B21A8)),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: textColor,
          fontSize: 9,
          fontWeight: FontWeight.w900,
          letterSpacing: 0.2,
        ),
      ),
    );
  }
}
