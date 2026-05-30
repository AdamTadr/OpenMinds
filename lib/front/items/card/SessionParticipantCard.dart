import 'package:flutter/material.dart';
import 'package:open_minds/data/models/session_participant_data.dart';

class SessionParticipantCard extends StatelessWidget {
  final SessionParticipantData session;
  final VoidCallback? onTap;

  const SessionParticipantCard({
    super.key,
    required this.session,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // DEBUG UI
    debugPrint("------------------------------------------");
    debugPrint("🎨 [PARTICIPANT CARD DEBUG] : ${session.title}");
    debugPrint("   • Statut temporel : ${session.timeStatus}");
    debugPrint("   • Couleur utilisée : ${session.statusColor}");
    debugPrint("   • Dates : ${session.beginingDate} -> ${session.endDate}");

    final String formatLabel = session.isOnline ? "Session en ligne" : (session.place.isNotEmpty ? session.place : "Paris 8ème arrondissement");
    final IconData formatIcon = session.isOnline ? Icons.videocam_outlined : Icons.location_on_outlined;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE5E7EB)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.02),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                // Indicateur de couleur basé sur le temps (Gris, Vert, Rouge)
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: session.statusColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    session.title,
                    style: const TextStyle(
                      color: Color(0xFF1A1A2E),
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                _buildBadge(session.statusColor),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(formatIcon, size: 14, color: Colors.grey.shade600),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    "$formatLabel • Du ${session.beginingDate} au ${session.endDate}",
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBadge(Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        'INSCRIT',
        style: TextStyle(
          color: color,
          fontSize: 9,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}
