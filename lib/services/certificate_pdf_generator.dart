import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../data/models/certificate_model.dart';
import '../data/user.dart';

// Couleurs identiques à AppColors
const _primary      = PdfColor.fromInt(0xFF5295C3);
const _primaryDark  = PdfColor.fromInt(0xFF1558B0);
const _primaryLight = PdfColor.fromInt(0xFFD6E8FF);
const _success      = PdfColor.fromInt(0xFF34A853);
const _textPrimary  = PdfColor.fromInt(0xFF1A1A2E);
const _textSecondary= PdfColor.fromInt(0xFF5F6368);
const _background   = PdfColor.fromInt(0xFFF0F4FF);

class CertificatePdfGenerator {
  static Future<void> generateAndShare(CertificateModel certificate) async {
    // Chargement des polices (support des accents français)
    final regular = await PdfGoogleFonts.nunitoRegular();
    final bold    = await PdfGoogleFonts.nunitoBold();
    final italic  = await PdfGoogleFonts.nunitoItalic();
    final light   = await PdfGoogleFonts.nunitoLight();

    final userName = User.currentUser?.fullName ?? 'Bénévole';
    final userRole = User.currentUser?.role ?? '';
    final title    = certificate.title;
    final score    = certificate.score;
    final date     = _formatDate(certificate.validationDate);
    final now      = _formatDate(DateTime.now());

    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: pw.EdgeInsets.zero,
        build: (pw.Context ctx) {
          return pw.Stack(
            children: [
              // ── Fond global légèrement teinté ──────────────────────────
              pw.Container(
                width: double.infinity,
                height: double.infinity,
                color: _background,
              ),

              // ── Bordure décorative extérieure ──────────────────────────
              pw.Padding(
                padding: const pw.EdgeInsets.all(16),
                child: pw.Container(
                  decoration: pw.BoxDecoration(
                    border: pw.Border.all(color: _primary, width: 3),
                    borderRadius: const pw.BorderRadius.all(pw.Radius.circular(8)),
                  ),
                  child: pw.Padding(
                    padding: const pw.EdgeInsets.all(8),
                    child: pw.Container(
                      decoration: pw.BoxDecoration(
                        border: pw.Border.all(color: _primaryLight, width: 1.5),
                        borderRadius: const pw.BorderRadius.all(pw.Radius.circular(6)),
                      ),
                    ),
                  ),
                ),
              ),

              // ── Contenu principal ──────────────────────────────────────
              pw.Column(
                children: [
                  // ── En-tête bleu ───────────────────────────────────────
                  pw.Container(
                    width: double.infinity,
                    padding: const pw.EdgeInsets.symmetric(vertical: 28),
                    decoration: const pw.BoxDecoration(
                      color: _primaryDark,
                      borderRadius: pw.BorderRadius.only(
                        topLeft:  pw.Radius.circular(8),
                        topRight: pw.Radius.circular(8),
                      ),
                    ),
                    child: pw.Column(
                      children: [
                        pw.Text(
                          'OPEN MINDS',
                          style: pw.TextStyle(
                            font: bold,
                            fontSize: 32,
                            color: PdfColors.white,
                            letterSpacing: 4,
                          ),
                        ),
                        pw.SizedBox(height: 6),
                        pw.Text(
                          'Association de Formation & Bénévolat',
                          style: pw.TextStyle(
                            font: light,
                            fontSize: 13,
                            color: _primaryLight,
                            letterSpacing: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // ── Corps du certificat ────────────────────────────────
                  pw.Expanded(
                    child: pw.Padding(
                      padding: const pw.EdgeInsets.symmetric(horizontal: 52),
                      child: pw.Column(
                        mainAxisAlignment: pw.MainAxisAlignment.center,
                        children: [
                          pw.SizedBox(height: 32),

                          // Titre du certificat
                          pw.Text(
                            'CERTIFICAT DE RÉUSSITE',
                            style: pw.TextStyle(
                              font: bold,
                              fontSize: 22,
                              color: _primaryDark,
                              letterSpacing: 3,
                            ),
                          ),
                          pw.SizedBox(height: 10),

                          // Ligne décorative
                          pw.Row(
                            children: [
                              pw.Expanded(child: pw.Divider(color: _primary, thickness: 1.5)),
                              pw.Padding(
                                padding: const pw.EdgeInsets.symmetric(horizontal: 10),
                                child: pw.Container(
                                  width: 8, height: 8,
                                  decoration: const pw.BoxDecoration(
                                    color: _primary,
                                    shape: pw.BoxShape.circle,
                                  ),
                                ),
                              ),
                              pw.Expanded(child: pw.Divider(color: _primary, thickness: 1.5)),
                            ],
                          ),

                          pw.SizedBox(height: 28),

                          pw.Text(
                            'Ce certificat atteste que',
                            style: pw.TextStyle(
                              font: regular,
                              fontSize: 14,
                              color: _textSecondary,
                            ),
                          ),

                          pw.SizedBox(height: 16),

                          // Nom de l'utilisateur
                          pw.Text(
                            userName.toUpperCase(),
                            style: pw.TextStyle(
                              font: bold,
                              fontSize: 28,
                              color: _textPrimary,
                              letterSpacing: 1.5,
                            ),
                          ),

                          if (userRole.isNotEmpty) ...[
                            pw.SizedBox(height: 6),
                            pw.Container(
                              padding: const pw.EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                              decoration: pw.BoxDecoration(
                                color: _primaryLight,
                                borderRadius: const pw.BorderRadius.all(pw.Radius.circular(20)),
                              ),
                              child: pw.Text(
                                userRole,
                                style: pw.TextStyle(
                                  font: regular,
                                  fontSize: 12,
                                  color: _primaryDark,
                                ),
                              ),
                            ),
                          ],

                          pw.SizedBox(height: 22),

                          pw.Text(
                            'a complété avec succès la formation',
                            style: pw.TextStyle(
                              font: regular,
                              fontSize: 14,
                              color: _textSecondary,
                            ),
                          ),

                          pw.SizedBox(height: 14),

                          // Titre de la formation
                          pw.Container(
                            padding: const pw.EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                            decoration: pw.BoxDecoration(
                              color: PdfColors.white,
                              borderRadius: const pw.BorderRadius.all(pw.Radius.circular(10)),
                              border: pw.Border.all(color: _primary, width: 1.5),
                            ),
                            child: pw.Text(
                              '« $title »',
                              textAlign: pw.TextAlign.center,
                              style: pw.TextStyle(
                                font: italic,
                                fontSize: 18,
                                color: _primaryDark,
                              ),
                            ),
                          ),

                          pw.SizedBox(height: 32),

                          // Score + Date côte à côte
                          pw.Row(
                            mainAxisAlignment: pw.MainAxisAlignment.center,
                            children: [
                              // Score
                              pw.Container(
                                padding: const pw.EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                                decoration: pw.BoxDecoration(
                                  color: _success,
                                  borderRadius: const pw.BorderRadius.all(pw.Radius.circular(10)),
                                ),
                                child: pw.Column(
                                  children: [
                                    pw.Text(
                                      'Score obtenu',
                                      style: pw.TextStyle(
                                        font: regular,
                                        fontSize: 11,
                                        color: PdfColors.white,
                                      ),
                                    ),
                                    pw.SizedBox(height: 4),
                                    pw.Text(
                                      '$score %',
                                      style: pw.TextStyle(
                                        font: bold,
                                        fontSize: 26,
                                        color: PdfColors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              pw.SizedBox(width: 24),

                              // Date
                              pw.Container(
                                padding: const pw.EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                                decoration: pw.BoxDecoration(
                                  color: PdfColors.white,
                                  borderRadius: const pw.BorderRadius.all(pw.Radius.circular(10)),
                                  border: pw.Border.all(color: _primaryLight, width: 1.5),
                                ),
                                child: pw.Column(
                                  children: [
                                    pw.Text(
                                      'Date de validation',
                                      style: pw.TextStyle(
                                        font: regular,
                                        fontSize: 11,
                                        color: _textSecondary,
                                      ),
                                    ),
                                    pw.SizedBox(height: 4),
                                    pw.Text(
                                      date,
                                      style: pw.TextStyle(
                                        font: bold,
                                        fontSize: 15,
                                        color: _textPrimary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          pw.SizedBox(height: 36),

                          // Ligne de signature
                          pw.Row(
                            mainAxisAlignment: pw.MainAxisAlignment.center,
                            children: [
                              pw.Column(
                                children: [
                                  pw.Container(width: 160, height: 1, color: _textSecondary),
                                  pw.SizedBox(height: 6),
                                  pw.Text(
                                    'Direction OpenMinds',
                                    style: pw.TextStyle(
                                      font: regular,
                                      fontSize: 11,
                                      color: _textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),

                          pw.Spacer(),
                        ],
                      ),
                    ),
                  ),

                  // ── Pied de page bleu ──────────────────────────────────
                  pw.Container(
                    width: double.infinity,
                    padding: const pw.EdgeInsets.symmetric(vertical: 14),
                    decoration: const pw.BoxDecoration(
                      color: _primaryDark,
                      borderRadius: pw.BorderRadius.only(
                        bottomLeft:  pw.Radius.circular(8),
                        bottomRight: pw.Radius.circular(8),
                      ),
                    ),
                    child: pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Padding(
                          padding: const pw.EdgeInsets.only(left: 24),
                          child: pw.Text(
                            'OpenMinds © ${DateTime.now().year}',
                            style: pw.TextStyle(
                              font: light,
                              fontSize: 11,
                              color: _primaryLight,
                            ),
                          ),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.only(right: 24),
                          child: pw.Text(
                            'Généré le $now',
                            style: pw.TextStyle(
                              font: light,
                              fontSize: 11,
                              color: _primaryLight,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );

    await Printing.layoutPdf(
      onLayout: (_) async => pdf.save(),
      name: 'certificat_${title.replaceAll(RegExp(r'[^a-zA-Z0-9]'), '_').toLowerCase()}',
    );
  }

  static String _formatDate(DateTime date) {
    const months = [
      '', 'janvier', 'février', 'mars', 'avril', 'mai', 'juin',
      'juillet', 'août', 'septembre', 'octobre', 'novembre', 'décembre',
    ];
    return '${date.day.toString().padLeft(2, '0')} ${months[date.month]} ${date.year}';
  }
}
