import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.darts.dart';

class ScreenLabel extends StatelessWidget {
  final String text;
  const ScreenLabel(this.text, {super.key});

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
    color: AppColors.primaryLight,
    child: Text(
      text,
      style: const TextStyle(
        color: AppColors.primary,
        fontWeight: FontWeight.bold,
        fontSize: 13,
        letterSpacing: 0.5,
      ),
    ),
  );
}
