import 'package:flutter/material.dart';

class EditorContentBlock {
  final String type; // 'subtitle' or 'text'
  final TextEditingController controller;

  EditorContentBlock({required this.type, String text = ''})
      : controller = TextEditingController(text: text);

  void dispose() {
    controller.dispose();
  }
}
