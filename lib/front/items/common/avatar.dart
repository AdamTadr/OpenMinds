import 'package:flutter/material.dart';

class Avatar extends StatelessWidget {
  final String initiales;
  final Color couleur;
  const Avatar({super.key, required this.initiales, required this.couleur});

  @override
  Widget build(BuildContext context) => Container(
    width: 36,
    height: 36,
    decoration: BoxDecoration(color: couleur, shape: BoxShape.circle),
    child: Center(
      child: Text(initiales, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
    ),
  );
}
