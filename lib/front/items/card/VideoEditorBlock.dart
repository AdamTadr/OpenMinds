import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';
import 'package:open_minds/front/items/card/CustomCard.dart';
import 'package:open_minds/front/items/common/EditorToolbar.dart';
import 'package:open_minds/front/items/form/InputField.dart';
import 'package:open_minds/front/items/text/FieldLabel.dart';

class VideoEditorBlock extends StatelessWidget {
  final TextEditingController urlController;
  final TextEditingController titleController;
  final TextEditingController descController;

  const VideoEditorBlock({
    super.key,
    required this.urlController,
    required this.titleController,
    required this.descController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const FieldLabel('Lien de la vidéo (YouTube)'),
        const SizedBox(height: 12),
        InputField(
          controller: urlController,
          hint: "https://www.youtube.com/watch?v=...",
        ),
        const SizedBox(height: 28),
        const FieldLabel('Titre et description de la vidéo'),
        const SizedBox(height: 12),
        CustomCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              const EditorToolbar(),
              const Divider(height: 1, color: AppColors.border),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: InputField(
                  controller: titleController,
                  hint: "Titre de la vidéo...",
                ),
              ),
              TextField(
                controller: descController,
                maxLines: 8,
                decoration: const InputDecoration(
                  hintText: "Ex: Comprendre les bases du système. Voici une description complète...",
                  hintStyle: TextStyle(color: AppColors.textHint, fontSize: 14),
                  contentPadding: EdgeInsets.all(16),
                  border: InputBorder.none,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
