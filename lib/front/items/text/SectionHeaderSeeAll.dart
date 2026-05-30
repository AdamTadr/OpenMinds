import 'package:flutter/material.dart';

class SectionHeaderSeeAll extends StatelessWidget {
  final String title;
  final VoidCallback onToutVoir;

  const SectionHeaderSeeAll({
    super.key,
    required this.title,
    required this.onToutVoir,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Color(0xFF1A3B5D),
            fontSize: 20,
            fontWeight: FontWeight.w900,
          ),
        ),
        TextButton(
          onPressed: onToutVoir,
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: const Size(50, 30),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: const Text(
            'Tout voir',
            style: TextStyle(
              color: Color(0xFFE28B5C),
              fontWeight: FontWeight.w700,
              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }
}
