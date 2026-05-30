import 'package:flutter/material.dart';

class ChapterHeader extends StatelessWidget {
  final int index;
  final String title;
  final String typeLabel;

  const ChapterHeader({
    super.key,
    required this.index,
    required this.title,
    required this.typeLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 56),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          "Chapitre ${index + 1} - $title - $typeLabel",
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: Color(0xFF6B7280),
          ),
        ),
      ),
    );
  }
}
