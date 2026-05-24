import 'package:flutter/material.dart';
import 'package:open_minds/front/items/form/SelectionCard.dart';

class TypeSelector extends StatelessWidget {
  final int selectedType;
  final Function(int) onTypeSelected;

  const TypeSelector({
    super.key,
    required this.selectedType,
    required this.onTypeSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: SelectionCard(
            icon: Icons.notes_rounded,
            label: 'Texte',
            isSelected: selectedType == 1,
            onTap: () => onTypeSelected(1),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: SelectionCard(
            icon: Icons.videocam_outlined,
            label: 'Vidéo',
            isSelected: selectedType == 2,
            onTap: () => onTypeSelected(2),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: SelectionCard(
            icon: Icons.check_circle_outline,
            label: 'Quiz',
            isSelected: selectedType == 3,
            onTap: () => onTypeSelected(3),
          ),
        ),
      ],
    );
  }
}
