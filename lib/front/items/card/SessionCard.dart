import 'package:flutter/material.dart';
import 'package:open_minds/data/models/session_data.dart';

class SessionCard extends StatelessWidget {
  final SessionData session;
  final VoidCallback? onTap;

  const SessionCard({
    super.key,
    required this.session,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // DEBUG UI
    debugPrint("------------------------------------------");
    debugPrint("🎨 [UI DEBUG] Carte Session: ${session.title}");
    debugPrint("   • Session ID : ${session.id}");
    debugPrint("   • Course ID  : ${session.courseId}");
    debugPrint("   • Status     : ${session.status}");
    debugPrint("------------------------------------------");

    final Color blueBrand = const Color(0xFF3B5BDB);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE5E7EB)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Bande latérale de couleur (Statut)
              Container(
                width: 6,
                color: session.statusColor,
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          // Petit indicateur de couleur
                          Container(
                            width: 8,
                            height: 8,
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
                                fontWeight: FontWeight.w800,
                                fontSize: 15,
                                color: Color(0xFF1A1A2E),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: session.badgeColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              session.badge,
                              style: TextStyle(
                                color: session.badgeColor,
                                fontSize: 9,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),

                      // Lieu et Dates (Début et Fin)
                      Row(
                        children: [
                          Icon(
                            session.isOnline ? Icons.videocam_outlined : Icons.location_on_outlined,
                            size: 14, 
                            color: const Color(0xFF9CA3AF),
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              "${session.isOnline ? 'Session en ligne' : (session.place.isNotEmpty ? session.place : 'Lieu non défini')} • Du ${session.date} au ${session.formattedEndDate}",
                              style: const TextStyle(
                                fontSize: 11,
                                color: Color(0xFF6B7280),
                                fontWeight: FontWeight.w500,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      // Heure
                      Row(
                        children: [
                          const Icon(Icons.access_time, size: 14, color: Color(0xFF9CA3AF)),
                          const SizedBox(width: 6),
                          Text(
                            session.time,
                            style: const TextStyle(
                              fontSize: 11,
                              color: Color(0xFF6B7280),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),

                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 12),
                        child: Divider(height: 1, color: Color(0xFFF3F4F6)),
                      ),

                      // Inscrits
                      Row(
                        children: [
                          const Icon(Icons.people_outline, size: 16, color: Color(0xFF9CA3AF)),
                          const SizedBox(width: 8),
                          const Text(
                            'INSCRITS',
                            style: TextStyle(
                              fontSize: 10,
                              color: Color(0xFF9CA3AF),
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.5,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            '${session.inscrits} / ${session.total}',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                              color: blueBrand,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF9FAFB),
                              shape: BoxShape.circle,
                              border: Border.all(color: const Color(0xFFF3F4F6)),
                            ),
                            child: const Icon(Icons.chevron_right, size: 20, color: Color(0xFF9CA3AF)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),

                      // Barre de progression
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: LinearProgressIndicator(
                          value: (session.total > 0) ? (session.inscrits / session.total) : 0,
                          minHeight: 6,
                          backgroundColor: const Color(0xFFF3F4F6),
                          valueColor: AlwaysStoppedAnimation<Color>(blueBrand),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
