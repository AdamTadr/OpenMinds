import 'package:flutter/material.dart';
import 'package:open_minds/data/models/participant_data.dart';

class ParticipantTile extends StatelessWidget {
  final ParticipantData participant;

  const ParticipantTile({
    super.key,
    required this.participant,
  });

  Color get _statusColor {
    switch (participant.status) {
      case ParticipantStatus.present:
        return const Color(0xFF10B981);
      case ParticipantStatus.en_attente:
        return const Color(0xFFF59E0B);
      case ParticipantStatus.en_ligne:
        return const Color(0xFF3B5BDB);
      case ParticipantStatus.absent:
        return const Color(0xFFEF4444);
    }
  }

  String get _statusLabel {
    switch (participant.status) {
      case ParticipantStatus.present:
        return 'PRÉSENT(E)';
      case ParticipantStatus.en_attente:
        return 'EN ATTENTE';
      case ParticipantStatus.en_ligne:
        return 'EN LIGNE';
      case ParticipantStatus.absent:
        return 'ABSENT(E)';
    }
  }

  @override
  Widget build(BuildContext context) {
    final initials = participant.name.split(' ').map((e) => e.isNotEmpty ? e[0] : '').take(2).join();
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 6,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: const Color(0xFF3B5BDB).withOpacity(0.12),
            child: Text(
              initials,
              style: const TextStyle(
                color: Color(0xFF3B5BDB),
                fontWeight: FontWeight.w700,
                fontSize: 13,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  participant.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: Color(0xFF1A1A2E),
                  ),
                ),
                Text(
                  participant.role,
                  style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: _statusColor.withOpacity(0.12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              _statusLabel,
              style: TextStyle(
                color: _statusColor,
                fontSize: 10,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
