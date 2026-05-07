import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.darts.dart';

class UpperLabel extends StatelessWidget {
  final String text;
  const UpperLabel(this.text, {super.key});

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: const TextStyle(color: AppColors.textSecondary, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.0),
  );
}
