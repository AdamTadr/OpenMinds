import 'package:flutter/material.dart';
import 'package:open_minds/data/controller/SectionEditorController.dart';
import 'package:open_minds/data/models/editor_content_block.dart';
import 'package:open_minds/front/items/list/EditorTexteBlock.dart';
import 'package:open_minds/front/items/button/DashedButton.dart';
import 'package:open_minds/front/items/text/FieldLabel.dart';

class TexteEditorView extends StatelessWidget {
  final SectionEditorController controller;
  final VoidCallback onStateChanged;

  const TexteEditorView({
    super.key,
    required this.controller,
    required this.onStateChanged,
  });

  @override
  Widget build(BuildContext context) {
    int subCount = 0;
    int textCount = 0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const FieldLabel('Contenu de la leçon'),
        const SizedBox(height: 12),
        ...List.generate(controller.texteBlocks.length, (index) {
          final block = controller.texteBlocks[index];
          String label = block.type == 'subtitle' ? "SOUS-TITRE #${++subCount}" : "TEXTE #${++textCount}";
          return EditorTexteBlock(
            block: block,
            label: label,
            onDelete: () {
              controller.texteBlocks.removeAt(index);
              onStateChanged();
            },
          );
        }),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: DashedButton(
                label: "+ Sous-titre", 
                onTap: () {
                  controller.texteBlocks.add(EditorContentBlock(type: 'subtitle'));
                  onStateChanged();
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: DashedButton(
                label: "+ Texte", 
                onTap: () {
                  controller.texteBlocks.add(EditorContentBlock(type: 'text'));
                  onStateChanged();
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}
