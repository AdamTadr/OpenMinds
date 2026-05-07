import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.darts.dart';

class ToolbarDivider extends StatelessWidget {
  const ToolbarDivider({super.key});

  @override
  Widget build(BuildContext context) => Container(
    width: 1,
    height: 18,
    margin: const EdgeInsets.symmetric(horizontal: 4),
    color: AppColors.border,
  );
}
