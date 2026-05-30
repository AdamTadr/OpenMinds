import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';
import 'package:open_minds/data/utils/section_parser.dart';

class SectionTextContent extends StatelessWidget {
  final String content;

  const SectionTextContent({super.key, required this.content});

  @override
  Widget build(BuildContext context) {
    final blocks = SectionParser.parseTexte(content);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: blocks.map((b) {
        final text = b.controller.text;
        bool isPointsCles = text.toLowerCase().contains("points clés");

        if (b.type == 'subtitle') {
          return Padding(
            padding: EdgeInsets.only(bottom: 12, top: isPointsCles ? 24 : 8),
            child: Text(
              text,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: isPointsCles ? const Color(0xFF166534) : AppColors.sessionDarkBlue,
              ),
            ),
          );
        } else {
          if (text.contains('•') || isPointsCles) {
            return Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              margin: const EdgeInsets.only(bottom: 24),
              decoration: BoxDecoration(
                color: const Color(0xFFF9FBF7),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Text(
                text,
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF166534),
                  height: 1.8,
                  fontWeight: FontWeight.w600,
                ),
              ),
            );
          }
          return Padding(
            padding: const EdgeInsets.only(bottom: 24),
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 15,
                color: Color(0xFF4B5563),
                height: 1.6,
                fontWeight: FontWeight.w500,
              ),
            ),
          );
        }
      }).toList(),
    );
  }
}
