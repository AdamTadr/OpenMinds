import 'dart:io';
import 'package:flutter/material.dart';
import 'package:open_minds/front/items/button/DashedButton.dart';

class ImagePickerField extends StatelessWidget {
  final File? image;
  final VoidCallback onPick;
  final VoidCallback onRemove;
  final String label;

  const ImagePickerField({
    super.key,
    required this.image,
    required this.onPick,
    required this.onRemove,
    this.label = "+ Ajouter une image de couverture",
  });

  @override
  Widget build(BuildContext context) {
    if (image != null) {
      return Stack(
        children: [
          Container(
            height: 180,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              image: DecorationImage(
                image: FileImage(image!),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            top: 8,
            right: 8,
            child: GestureDetector(
              onTap: onRemove,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                child: const Icon(Icons.close, color: Colors.red, size: 20),
              ),
            ),
          ),
        ],
      );
    }

    return DashedButton(
      label: label,
      onTap: onPick,
    );
  }
}
