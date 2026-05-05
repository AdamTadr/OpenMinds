import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.darts.dart';
import 'package:open_minds/items/badge/StatusBadge.dart';

enum FormationContentType { texte, video, quiz, mixed }

class FormationCard extends StatelessWidget {
  final String title;
  final FormationStatus status;
  final FormationContentType contentType;
  final String duration;
  final VoidCallback onTap;

  const FormationCard({
    super.key,
    required this.title,
    required this.status,
    required this.duration,
    this.contentType = FormationContentType.mixed,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            // Icône type de contenu
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.primaryPale,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                _iconForType(contentType),
                color: AppColors.primary,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),

            // Titre + sous-titre + badge
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      StatusBadge(status: status),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Texte · Vidéo · Quiz · $duration',
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),

            // Chevron
            const Icon(
              Icons.chevron_right,
              color: AppColors.textHint,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  IconData _iconForType(FormationContentType type) => switch (type) {
    FormationContentType.video  => Icons.play_circle_outline,
    FormationContentType.quiz   => Icons.check_circle_outline,
    FormationContentType.texte  => Icons.subject,
    FormationContentType.mixed  => Icons.menu_book_outlined,
  };
}