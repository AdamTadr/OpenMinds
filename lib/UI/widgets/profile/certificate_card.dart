import 'package:flutter/material.dart';

import '../../../color/AppColors.darts.dart';
import '../../../data/models/certificate_model.dart';
import 'certificate_item.dart';

class CertificateCard extends StatelessWidget {
  final List<CertificateModel> certificates;
  final ValueChanged<CertificateModel> onPdfTap;

  const CertificateCard({
    super.key,
    required this.certificates,
    required this.onPdfTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: AppColors.textPrimary.withOpacity(0.12),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: List.generate(certificates.length, (index) {
          final certificate = certificates[index];
          final isLastItem = index == certificates.length - 1;

          return Column(
            children: [
              CertificateItem(
                certificate: certificate,
                onPdfTap: () => onPdfTap(certificate),
              ),
              if (!isLastItem)
                const Divider(
                  height: 1,
                  thickness: 1,
                  color: AppColors.border,
                ),
            ],
          );
        }),
      ),
    );
  }
}