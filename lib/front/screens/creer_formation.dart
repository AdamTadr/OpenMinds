import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';
import 'package:open_minds/data/controller/CreerFormationController.dart';
import 'package:open_minds/data/models/section_data.dart';
import 'package:open_minds/front/items/button/DashedButton.dart';
import 'package:open_minds/front/items/button/PrimaryButton.dart';
import 'package:open_minds/front/items/card/InfoGeneralesFormCard.dart';
import 'package:open_minds/front/items/card/StructureFormCard.dart';
import 'package:open_minds/front/items/list/SessionsFormList.dart';
import 'package:open_minds/front/items/text/SectionHeader.dart';
import 'package:open_minds/front/items/navigation/BackHeader.dart';
import 'package:open_minds/front/screens/section_editor.dart';

class CreerFormationScreen extends StatefulWidget {
  const CreerFormationScreen({super.key});

  @override
  State<CreerFormationScreen> createState() => _CreerFormationScreenState();
}

class _CreerFormationScreenState extends State<CreerFormationScreen> {
  final CreerFormationController _controller = CreerFormationController();

  @override
  void initState() {
    super.initState();
    _controller.loadFormateurs(() {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _refresh() {
    if (mounted) setState(() {});
  }

  /// Ouvre l'éditeur de section pour création ou modification
  Future<void> _ouvrirEditeurSection({SectionData? section, int? index}) async {
    final result = await Navigator.push<dynamic>(
      context,
      MaterialPageRoute(
        builder: (context) => SectionEditorPage(
          sectionToEdit: section,
          index: index,
        ),
      ),
    );

    if (result != null && result is Map) {
      final newSection = result['section'] as SectionData;
      final idx = result['index'] as int?;

      if (idx != null) {
        _controller.updateSection(idx, newSection, _refresh);
      } else {
        _controller.ajouterSection(newSection, _refresh);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
              child: BackHeader(
                title: 'Créer une formation',
                onBack: () => Navigator.of(context).maybePop(),
              ),
            ),
            
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // --- SECTION : INFORMATIONS GÉNÉRALES ---
                    const SectionHeader(label: 'INFORMATIONS GÉNÉRALES', color: AppColors.primary),
                    const SizedBox(height: 12),
                    InfoGeneralesFormCard(
                      titreController: _controller.titreController,
                      descriptionController: _controller.descriptionController,
                      format: _controller.format,
                      onFormatChanged: (v) {
                        _controller.format = v!;
                        _refresh();
                      },
                    ),
                    const SizedBox(height: 12),
                    
                    // --- AJOUT IMAGE ---
                    if (_controller.selectedImage != null)
                      Stack(
                        children: [
                          Container(
                            height: 180,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              image: DecorationImage(
                                image: FileImage(_controller.selectedImage!),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Positioned(
                            top: 8,
                            right: 8,
                            child: GestureDetector(
                              onTap: () => setState(() {
                                _controller.selectedImage = null;
                                _controller.imageName = null;
                                _controller.imageHash = null;
                              }),
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                                child: const Icon(Icons.close, color: Colors.red, size: 20),
                              ),
                            ),
                          ),
                        ],
                      )
                    else
                      DashedButton(
                        label: "+ Ajouter une image de couverture",
                        onTap: () => _controller.choisirImage(_refresh),
                      ),
                    
                    const SizedBox(height: 24),

                    // --- SECTION : PROGRAMMATION DES SESSIONS ---
                    const SectionHeader(label: 'PROGRAMMATION DES SESSIONS', color: AppColors.primary),
                    const SizedBox(height: 12),
                    SessionsFormList(
                      controller: _controller,
                      onRefresh: _refresh,
                    ),
                    const SizedBox(height: 12),
                    DashedButton(
                      label: '+ Ajouter une session', 
                      onTap: () => _controller.ajouterSession(_refresh),
                    ),
                    const SizedBox(height: 24),

                    // --- SECTION : STRUCTURE DE LA FORMATION ---
                    const SectionHeader(label: 'STRUCTURE DE LA FORMATION', color: AppColors.primary),
                    const SizedBox(height: 12),
                    StructureFormCard(
                      sections: _controller.sections,
                      onAddSection: () => _ouvrirEditeurSection(),
                      onEditSection: (idx) => _ouvrirEditeurSection(
                        section: _controller.sections[idx],
                        index: idx,
                      ),
                      onDeleteSection: (idx) {
                        _controller.supprimerSection(idx, _refresh);
                      },
                    ),
                    const SizedBox(height: 12),
                    DashedButton(
                      label: '+ Ajouter une section', 
                      onTap: () => _ouvrirEditeurSection(),
                    ),
                    const SizedBox(height: 32),

                    primary_button(
                      text: 'Sauvegarder la formation',
                      color: AppColors.primary,
                      isLoading: _controller.saving,
                      onPressed: () => _controller.sauvegarder(context, _refresh),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
