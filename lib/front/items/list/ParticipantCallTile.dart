import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';
import 'package:open_minds/data/models/session_call_participant.dart';
import 'package:open_minds/front/items/common/avatar.dart';

class ParticipantCallTile extends StatelessWidget {
  final SessionCallParticipant participant;
  final VoidCallback? onTap;

  const ParticipantCallTile({
    super.key,
    required this.participant,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Calcul de la couleur du badge selon le statut réel
    final Color badgeColor = switch (participant.status) {
      CallStatus.signed  => const Color(0xFF10B981), // Vert
      CallStatus.absent  => const Color(0xFFEF4444), // Rouge
      CallStatus.pending => const Color(0xFF9CA3AF), // Gris
    };

    final String badgeText = switch (participant.status) {
      CallStatus.signed  => "PRÉSENT (SIGNÉ)",
      CallStatus.absent  => "ABSENT",
      CallStatus.pending => "EN ATTENTE",
    };

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFF1F1F1)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.02),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Avatar(
              initiales: participant.initials,
              couleur: AppColors.primary,
              picturePath: participant.picturePath,
              size: 48,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    participant.fullName,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: Color(0xFF1A1A2E),
                    ),
                  ),
                  Text(
                    participant.role,
                    style: TextStyle(
                      color: Colors.grey.shade500,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            _buildStatusBadge(badgeText, badgeColor),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.w900,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
