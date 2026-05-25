import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';

class ErrorRetry extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const ErrorRetry({
    super.key,
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            message,
            style: const TextStyle(color: AppColors.error, fontSize: 13),
          ),
        ),
        TextButton(
          onPressed: onRetry,
          child: const Text(
            'Réessayer',
            style: TextStyle(color: AppColors.primary),
          ),
        ),
      ],
    );
  }
}
