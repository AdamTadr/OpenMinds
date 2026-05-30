import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';
import 'package:open_minds/data/controller/CreerFormationController.dart';
import 'package:open_minds/data/models/section_data.dart';
import 'package:open_minds/data/models/catalogue_formation_data.dart';
import 'package:open_minds/data/api/config.dart';
import 'package:open_minds/front/items/button/DashedButton.dart';
import 'package:open_minds/front/items/button/PrimaryButton.dart';
import 'package:open_minds/front/items/card/InfoGeneralesFormCard.dart';
import 'package:open_minds/front/items/card/StructureFormCard.dart';
import 'package:open_minds/front/items/list/SessionsFormList.dart';
import 'package:open_minds/front/items/text/SectionHeader.dart';
import 'package:open_minds/front/items/navigation/BackHeader.dart';
import 'package:open_minds/front/screens/section_editor.dart';
import 'package:open_minds/front/screens/main_navigation_shell.dart';

class CreerFormationScreen extends StatefulWidget {
  final CatalogueFormationData? formationToEdit;

  const CreerFormationScreen({super.key, this.formationToEdit});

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

    if (widget.formationToEdit != null) {
      _controller.initForEdit(widget.formationToEdit!, _refresh);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _refresh() {
    if (mounted) setState(() {});
  }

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
    final bool isEditing = widget.formationToEdit != null;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
              child: isEditing 
                ? BackHeader(
                    title: "Modifier la formation",
                    onBack: () => Navigator.pop(context),
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Créer une formation',
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 26,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      // Redirection vers l'onglet MODIFIER (index 4)
                      IconButton(
                        onPressed: () => MainNavigationShell.of(context)?.setTab(4),
                        icon: const Icon(Icons.edit_note, color: AppColors.primary, size: 30),
                        tooltip: "Modifier une formation existante",
                      ),
                    ],
                  ),
            ),
            
            Expanded(
              child: _controller.loadingData 
                ? const Center(child: CircularProgressIndicator(color: AppColors.primary))
                : SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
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
                    
                    if (_controller.selectedImage != null)
                      _buildImagePreview(FileImage(_controller.selectedImage!))
                    else if (_controller.existingImageUrl != null)
                      _buildImagePreview(NetworkImage("${Config.baseUrl}/${_controller.existingImageUrl!}"))
                    else
                      DashedButton(
                        label: "+ Ajouter une image de couverture",
                        onTap: () => _controller.choisirImage(_refresh),
                      ),
                    
                    const SizedBox(height: 24),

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
                      text: isEditing ? 'Mettre à jour la formation' : 'Sauvegarder la formation',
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

  Widget _buildImagePreview(ImageProvider image) {
    return Stack(
      children: [
        Container(
          height: 180,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            image: DecorationImage(
              image: image,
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
              _controller.existingImageUrl = null;
            }),
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
              child: const Icon(Icons.close, color: Colors.red, size: 20),
            ),
          ),
        ),
      ],
    );
  }
}
