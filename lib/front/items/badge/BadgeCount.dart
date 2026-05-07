import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.darts.dart';

class BadgeCount extends StatelessWidget {
  final int count;
  final Color color;
  final Color bg;
  final bool bordered;
  const BadgeCount({
    super.key,
    required this.count,
    required this.color,
    required this.bg,
    this.bordered = false,
  });

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(12),
      border: bordered ? Border.all(color: AppColors.border) : null,
    ),
    child: Text('$count', style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.bold)),
  );
}
