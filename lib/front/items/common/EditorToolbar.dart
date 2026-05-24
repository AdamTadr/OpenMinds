import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';
import 'package:open_minds/front/items/common/ToolbarDivider.dart';

class EditorToolbar extends StatelessWidget {
  const EditorToolbar({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(12),
      child: Row(
        children: [
          _ToolbarIcon(Icons.format_bold),
          SizedBox(width: 16),
          _ToolbarIcon(Icons.format_italic),
          SizedBox(width: 16),
          ToolbarDivider(),
          SizedBox(width: 16),
          _ToolbarIcon(Icons.format_align_left),
          SizedBox(width: 16),
          ToolbarDivider(),
          SizedBox(width: 16),
          _ToolbarIcon(Icons.link),
        ],
      ),
    );
  }
}

class _ToolbarIcon extends StatelessWidget {
  final IconData icon;
  const _ToolbarIcon(this.icon);

  @override
  Widget build(BuildContext context) {
    return Icon(icon, color: AppColors.textSecondary, size: 20);
  }
}
