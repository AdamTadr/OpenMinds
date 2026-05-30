import 'package:flutter/material.dart';
import 'package:open_minds/data/models/formation_status.dart';

enum FormationContentType { texte, video, quiz, mixed }

class FormationCard extends StatelessWidget {
  final String title;
  final String description;
  final FormationStatus status;
  final FormationContentType contentType;
  final VoidCallback onTap;

  const FormationCard({
    super.key,
    required this.title,
    required this.description,
    required this.status,
    this.contentType = FormationContentType.mixed,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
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
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: _colorForType(contentType).withOpacity(0.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    _iconForType(contentType),
                    color: _colorForType(contentType),
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          color: Color(0xFF1A1A2E),
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                _StatusBadge(status: status),
              ],
            ),
            if (description.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(
                description,
                style: const TextStyle(
                  color: Color(0xFF6B7280),
                  fontSize: 13,
                  height: 1.4,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ],
        ),
      ),
    );
  }

  IconData _iconForType(FormationContentType type) => switch (type) {
    FormationContentType.video  => Icons.videocam_outlined,
    FormationContentType.quiz   => Icons.check_circle_outline,
    FormationContentType.texte  => Icons.menu_book_outlined,
    FormationContentType.mixed  => Icons.menu_book_outlined,
  };

  Color _colorForType(FormationContentType type) => switch (type) {
    FormationContentType.video  => const Color(0xFFD97706),
    FormationContentType.quiz   => const Color(0xFF059669),
    FormationContentType.texte  => const Color(0xFF059669),
    FormationContentType.mixed  => const Color(0xFF059669),
  };
}

class _StatusBadge extends StatelessWidget {
  final FormationStatus status;

  const _StatusBadge({required this.status});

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
