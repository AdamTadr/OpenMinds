import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';
import 'package:open_minds/data/models/catalogue_formation_data.dart';
import 'package:open_minds/data/utils/image_utils.dart';
import 'package:open_minds/front/items/button/PrimaryButton.dart';

class CatalogueCard extends StatelessWidget {
  final CatalogueFormationData formation;
  final VoidCallback onInscrire;

  const CatalogueCard({
    super.key,
    required this.formation,
    required this.onInscrire,
  });

  @override
  Widget build(BuildContext context) {
    final String? imagePath = formation.imagePath;
    final bool hasImage = imagePath != null && imagePath.isNotEmpty;
    final String fullImageUrl = ImageUtils.getFullUrl(imagePath);

    if (hasImage) {
      print("DEBUG: Rendering CatalogueCard for '${formation.title}' - Final URL: $fullImageUrl");
    } else {
      print("DEBUG: Rendering CatalogueCard for '${formation.title}' - No image path provided.");
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            child: hasImage
                ? Image.network(
                    fullImageUrl,
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      print("DEBUG: Error loading image for '${formation.title}' from $fullImageUrl - Error: $error");
                      return _buildImagePlaceholder();
                    },
                  )
                : _buildImagePlaceholder(),
          ),
          
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  formation.title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    color: AppColors.sessionDarkBlue,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${formation.duration} - ${formation.level}',
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.textHint,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  formation.description,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 24),
                primary_button(
                  text: "M'inscrire",
                  color: AppColors.sessionBlue,
                  onPressed: onInscrire,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImagePlaceholder() {
    return Container(
      height: 180,
      width: double.infinity,
      color: AppColors.sessionLightGrey,
      child: const Icon(Icons.image_outlined, size: 48, color: Color(0xFFD1D5DB)),
    );
  }
}
