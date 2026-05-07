import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.darts.dart';
import 'package:open_minds/data/section_data.dart';
import 'package:open_minds/data/section_type.dart';

class SectionItem extends StatelessWidget {
  final SectionData section;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  const SectionItem({
    super.key,
    required this.section,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final (Color tagBg, Color tagColor, IconData tagIcon, String tagLabel) = switch (section.type) {
      SectionType.video => (AppColors.secondaryPale, AppColors.secondary,     Icons.play_circle_outline,  'Vidéo'),
      SectionType.quiz  => (const Color(0xFFE8F5E9), AppColors.success,       Icons.check_circle_outline, 'Quiz'),
      SectionType.texte => (AppColors.surface,        AppColors.textSecondary, Icons.subject,              'Texte'),
    };

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      child: Row(children: [
        const Icon(Icons.drag_indicator, color: AppColors.textHint, size: 20),
        const SizedBox(width: 8),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(
              section.titre,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(color: tagBg, borderRadius: BorderRadius.circular(6)),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Icon(tagIcon, color: tagColor, size: 12),
                const SizedBox(width: 4),
                Text(tagLabel, style: TextStyle(color: tagColor, fontSize: 11, fontWeight: FontWeight.w600)),
              ]),
            ),
          ]),
        ),
        IconButton(
          icon: const Icon(Icons.edit_outlined, color: AppColors.textSecondary, size: 18),
          onPressed: onEdit,
          constraints: const BoxConstraints(),
          padding: const EdgeInsets.all(6),
        ),
        IconButton(
          icon: const Icon(Icons.delete_outline, color: AppColors.textSecondary, size: 18),
          onPressed: onDelete,
          constraints: const BoxConstraints(),
          padding: const EdgeInsets.all(6),
        ),
      ]),
    );
  }
}
