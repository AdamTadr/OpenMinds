import 'package:flutter/material.dart';

class SectionHeader extends StatelessWidget {
  final String label;
  final Color color;

  const SectionHeader({super.key, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        color: color,
        letterSpacing: 1,
      ),
    );
  }
}
