import 'package:flutter/material.dart';
import 'package:open_minds/data/api/config.dart';

class Avatar extends StatelessWidget {
  final String initiales;
  final Color couleur;
  final String? picturePath;
  final double size;

  const Avatar({
    super.key,
    required this.initiales,
    required this.couleur,
    this.picturePath,
    this.size = 36,
  });

  @override
  Widget build(BuildContext context) {
    final bool hasPicture = picturePath != null && picturePath!.isNotEmpty;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: couleur,
        shape: BoxShape.circle,
        image: hasPicture
            ? DecorationImage(
                image: NetworkImage('${Config.baseUrl}/$picturePath'),
                fit: BoxFit.cover,
              )
            : null,
      ),
      child: !hasPicture
          ? Center(
              child: Text(
                initiales,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: size * 0.36,
                ),
              ),
            )
          : null,
    );
  }
}
