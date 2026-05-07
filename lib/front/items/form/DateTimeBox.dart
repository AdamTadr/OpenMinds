import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.darts.dart';

class DateTimeBox extends StatelessWidget {
  final String value;
  final IconData icon;
  const DateTimeBox({super.key, required this.value, required this.icon});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
    decoration: BoxDecoration(border: Border.all(color: AppColors.border), borderRadius: BorderRadius.circular(8)),
    child: Row(children: [
      Text(value, style: const TextStyle(color: AppColors.textPrimary, fontSize: 14)),
      const Spacer(),
      Icon(icon, color: AppColors.textSecondary, size: 18),
    ]),
  );
}
