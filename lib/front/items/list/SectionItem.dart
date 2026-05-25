import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';
import 'package:open_minds/data/models/section_data.dart';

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
    // Mapping des types (1 = Texte, 2 = Vidéo, 3 = Quiz) vers le style visuel
    final (Color tagBg, Color tagColor, IconData tagIcon, String tagLabel) = switch (section.type) {
      1 => (AppColors.surface, AppColors.textSecondary, Icons.subject, 'Texte'),
      2 => (const Color(0xFFFFE8DF), const Color(0xFFFF6B35), Icons.play_circle_outline, 'Vidéo'),
      3 => (const Color(0xFFE8F5E9), const Color(0xFF34A853), Icons.check_circle_outline, 'Quiz'),
      _ => (AppColors.surface, AppColors.textSecondary, Icons.help_outline, 'Inconnu'),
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
