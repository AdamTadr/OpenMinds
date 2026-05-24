import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';
import 'package:open_minds/data/controller/SectionEditorController.dart';
import 'package:open_minds/front/items/navigation/BackHeader.dart';
import 'package:open_minds/front/items/text/FieldLabel.dart';
import 'package:open_minds/front/items/form/InputField.dart';
import 'package:open_minds/front/items/form/TypeSelector.dart';
import 'package:open_minds/front/items/button/PrimaryButton.dart';
import 'package:open_minds/front/items/editor/TexteEditorView.dart';
import 'package:open_minds/front/items/editor/QuizEditorView.dart';
import 'package:open_minds/front/items/card/VideoEditorBlock.dart';

class SectionEditorPage extends StatefulWidget {
  const SectionEditorPage({super.key});

  @override
  State<SectionEditorPage> createState() => _SectionEditorPageState();
}

class _SectionEditorPageState extends State<SectionEditorPage> {
  final SectionEditorController _controller = SectionEditorController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _refresh() => setState(() {});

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
                title: 'Editeur de section',
                onBack: () => Navigator.of(context).pop(),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const FieldLabel('Titre de la section'),
                    const SizedBox(height: 12),
                    InputField(
                      controller: _controller.titreSectionController,
                      hint: "Ex: Chapitre 1 - Posture de l'accompagnant",
                    ),
                    const SizedBox(height: 28),

                    const FieldLabel('Type de contenu'),
                    const SizedBox(height: 12),
                    TypeSelector(
                      selectedType: _controller.typeSelectionne,
                      onTypeSelected: (val) => setState(() => _controller.typeSelectionne = val),
                    ),
                    const SizedBox(height: 28),

                    if (_controller.typeSelectionne == 1)
                      TexteEditorView(
                        controller: _controller,
                        onStateChanged: _refresh,
                      ),
                    if (_controller.typeSelectionne == 2)
                      VideoEditorBlock(
                        urlController: _controller.videoUrlController,
                        titleController: _controller.videoTitleController,
                        descController: _controller.videoDescController,
                      ),
                    if (_controller.typeSelectionne == 3)
                      QuizEditorView(
                        controller: _controller,
                        onStateChanged: _refresh,
                      ),
                    
                    const SizedBox(height: 32),

                    primary_button(
                      text: "Créer la section",
                      color: AppColors.primary,
                      onPressed: () => _controller.handleCreateSection(context),
                    ),
                    const SizedBox(height: 40),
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
