import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.darts.dart';
import 'package:open_minds/data/models/certificate_model.dart';
import 'package:open_minds/UI/widgets/certification/certificat_card.dart';
import 'package:open_minds/services/certificate_pdf_generator.dart';

/// Page de détail d'un certificat obtenu par le bénévole.
///
/// Reçoit un [CertificateModel] via les arguments de navigation :
///   Navigator.pushNamed(context, '/certificat-detail', arguments: certificate)
///
/// Aucun repository ni use case — données issues du mock existant
/// dans MockProfileData.certificates.
class CertificatDetailPage extends StatelessWidget {
  final CertificateModel certificate;

  const CertificatDetailPage({super.key, required this.certificate});

  @override
  Widget build(BuildContext context) {
    // ── Récupération de l'argument ─────────────────────────────────────────
    // Adapte ici si le projet utilise GoRouter (extra) ou AutoRoute (args).


    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              // ── En-tête : bouton retour + titre ───────────────────────
              _Header(),

              const SizedBox(height: 40),

              // ── Icône centrale ────────────────────────────────────────
              Center(child: _CertificatIcon()),

              const SizedBox(height: 40),

              // ── Carte blanche avec les infos du certificat ────────────
              CertificatCard(certificate: certificate),

              const Spacer(),

              // ── Bouton "Télécharger le PDF" ───────────────────────────
              _DownloadButton(certificate: certificate),

              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Widgets privés — aucune logique métier
// ─────────────────────────────────────────────────────────────────────────────

/// En-tête avec bouton retour circulaire bleu et titre centré.
class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Bouton retour : cercle bleu primaire avec chevron blanc
        GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.chevron_left,
              color: Colors.white,
              size: 26,
            ),
          ),
        ),

        const SizedBox(width: 16),

        Text(
          'Certificat',
          style: TextStyle(
            color: AppColors.primaryDark,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

/// Grand cercle bleu clair avec icône document outline.
/// Badge vert ✓ positionné en bas à droite.
class _CertificatIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Cercle fond bleu clair
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            color: AppColors.primaryLight,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.insert_drive_file_outlined,
            size: 56,
            color: AppColors.primary,
          ),
        ),

        // Badge ✓ vert en bas à droite
        Positioned(
          bottom: 2,
          right: 2,
          child: Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: AppColors.success,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.background, width: 2),
            ),
            child: const Icon(
              Icons.check,
              color: Colors.white,
              size: 16,
            ),
          ),
        ),
      ],
    );
  }
}

/// Bouton pleine largeur "Télécharger le PDF".
/// Génère le PDF à la volée et ouvre le partage système.
class _DownloadButton extends StatefulWidget {
  final CertificateModel certificate;

  const _DownloadButton({required this.certificate});

  @override
  State<_DownloadButton> createState() => _DownloadButtonState();
}

class _DownloadButtonState extends State<_DownloadButton> {
  bool _isGenerating = false;

  Future<void> _onPressed() async {
    setState(() => _isGenerating = true);
    try {
      await CertificatePdfGenerator.generateAndShare(widget.certificate);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erreur lors de la génération : $e'),
            backgroundColor: AppColors.error,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isGenerating = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: _isGenerating ? null : _onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          disabledBackgroundColor: AppColors.primaryLight,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        child: _isGenerating
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: AppColors.primary,
                ),
              )
            : const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.download_rounded, size: 20),
                  SizedBox(width: 8),
                  Text('Télécharger le PDF'),
                ],
              ),
      ),
    );
  }
}
