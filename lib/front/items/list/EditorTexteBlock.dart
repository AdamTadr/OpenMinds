import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';
import 'package:open_minds/data/models/editor_content_block.dart';
import 'package:open_minds/front/items/text/UpperLabel.dart';
import 'package:open_minds/front/items/form/InputField.dart';

class EditorTexteBlock extends StatelessWidget {
  final EditorContentBlock block;
  final String label;
  final VoidCallback onDelete;

  const EditorTexteBlock({
    super.key,
    required this.block,
    required this.label,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              UpperLabel(label),
              IconButton(
                icon: const Icon(Icons.delete_outline, size: 18, color: AppColors.error),
                onPressed: onDelete,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),
          const SizedBox(height: 8),
          InputField(
            controller: block.controller,
            hint: block.type == 'subtitle' ? "Saisissez votre sous-titre..." : "Commencez à rédiger votre contenu...",
            maxLines: block.type == 'subtitle' ? 1 : 5,
          ),
        ],
      ),
    );
  }
}
