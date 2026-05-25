import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';
import 'package:open_minds/data/models/section_data.dart';
import 'package:open_minds/front/items/card/CustomCard.dart';
import 'package:open_minds/front/items/badge/BadgeCount.dart';
import 'package:open_minds/front/items/text/UpperLabel.dart';
import 'package:open_minds/front/items/list/SectionItem.dart';

class StructureFormCard extends StatelessWidget {
  final List<SectionData> sections;
  final VoidCallback onAddSection;
  final Function(int) onEditSection;
  final Function(int) onDeleteSection;

  const StructureFormCard({
    super.key,
    required this.sections,
    required this.onAddSection,
    required this.onEditSection,
    required this.onDeleteSection,
  });

  @override
  Widget build(BuildContext context) {
    if (sections.isEmpty) {
      return CustomCard(
        child: const Center(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Aucune section — appuyez sur "+ Ajouter une section"',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      );
    }

    return CustomCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const UpperLabel('LISTE DES SECTIONS'),
                const Spacer(),
                BadgeCount(
                  count: sections.length,
                  color: AppColors.textSecondary,
                  bg: AppColors.surface,
                  bordered: true,
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: AppColors.border),
          ...List.generate(
            sections.length,
            (i) => Column(
              children: [
                SectionItem(
                  section: sections[i],
                  onEdit: () => onEditSection(i),
                  onDelete: () => onDeleteSection(i),
                ),
                if (i < sections.length - 1)
                  const Divider(height: 1, color: AppColors.border),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
