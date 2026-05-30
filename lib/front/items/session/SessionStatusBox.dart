import 'package:flutter/material.dart';

class SessionStatusBox extends StatelessWidget {
  final String title;
  final String subtitle;
  final Color color;
  final Color backgroundColor;
  final IconData icon;
  final bool isSmallIcon;

  const SessionStatusBox({
    super.key,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.backgroundColor,
    required this.icon,
    this.isSmallIcon = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: color,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: isSmallIcon ? 8 : 16,
                color: color,
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: color.withOpacity(0.8),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
