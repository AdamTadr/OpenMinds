import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';
import 'package:open_minds/data/models/formateur_data.dart';
import 'package:open_minds/front/items/common/avatar.dart';

class AssigneItem extends StatelessWidget {
  final FormateurData formateur;
  final VoidCallback onRetirer;
  const AssigneItem({super.key, required this.formateur, required this.onRetirer});

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 8),
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    decoration: BoxDecoration(color: AppColors.primaryPale, borderRadius: BorderRadius.circular(10)),
    child: Row(children: [
      Avatar(
        initiales: formateur.initiales, 
        couleur: formateur.couleur,
        picturePath: formateur.picturePath,
      ),
      const SizedBox(width: 10),
      Expanded(
        child: Text(formateur.nom, style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.textPrimary, fontSize: 14)),
      ),
      GestureDetector(
        onTap: onRetirer,
        child: Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: AppColors.error)),
          child: const Icon(Icons.remove, color: AppColors.error, size: 16),
        ),
      ),
    ]),
  );
}
