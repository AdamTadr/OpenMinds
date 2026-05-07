import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.darts.dart';
import 'package:open_minds/data/type_contenu.dart';
import 'package:open_minds/front/items/common/ToolbarDivider.dart';

class EditerSectionContent extends StatefulWidget {
  const EditerSectionContent({super.key});

  @override
  State<EditerSectionContent> createState() => _EditerSectionContentState();
}

class _EditerSectionContentState extends State<EditerSectionContent> {
  final _titreController = TextEditingController();
  final _contenuController = TextEditingController();
  TypeContenu _typeSelectionne = TypeContenu.texte;

  @override
  void dispose() {
    _titreController.dispose();
    _contenuController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _label('Titre de la section'),
          const SizedBox(height: 8),
          _titreField(),
          const SizedBox(height: 20),
          _label('Type de contenu'),
          const SizedBox(height: 10),
          _typeSelector(),
          const SizedBox(height: 20),
          _label('Contenu de la leçon'),
          const SizedBox(height: 8),
          _contenuEditor(),
        ],
      ),
    );
  }

  Widget _label(String text) => Text(
    text,
    style: const TextStyle(color: AppColors.primaryDark, fontSize: 15, fontWeight: FontWeight.bold),
  );

  Widget _titreField() => TextField(
    controller: _titreController,
    style: const TextStyle(color: AppColors.textPrimary, fontSize: 14),
    decoration: InputDecoration(
      hintText: "Ex: Chapitre 1 - Posture de l'accompagnant",
      hintStyle: const TextStyle(color: AppColors.textHint, fontSize: 14),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      filled: true,
      fillColor: AppColors.white,
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: AppColors.border)),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: AppColors.primary)),
    ),
  );

  Widget _typeSelector() => Row(
    children: [
      Expanded(child: _typeButton(TypeContenu.texte, Icons.subject,              'Texte')),
      const SizedBox(width: 10),
      Expanded(child: _typeButton(TypeContenu.video, Icons.videocam_outlined,    'Vidéo')),
      const SizedBox(width: 10),
      Expanded(child: _typeButton(TypeContenu.quiz,  Icons.check_circle_outline, 'Quiz')),
    ],
  );

  Widget _typeButton(TypeContenu type, IconData icon, String label) {
    final selected = _typeSelectionne == type;
    return GestureDetector(
      onTap: () => setState(() => _typeSelectionne = type),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: selected ? AppColors.primaryLight : AppColors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: selected ? AppColors.primary : AppColors.border, width: selected ? 1.5 : 1),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: selected ? AppColors.primary : AppColors.textSecondary, size: 22),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                color: selected ? AppColors.primary : AppColors.textSecondary,
                fontSize: 13,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _contenuEditor() => Container(
    decoration: BoxDecoration(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: AppColors.border),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _toolbar(),
        const Divider(height: 1, color: AppColors.border),
        TextField(
          controller: _contenuController,
          maxLines: 10,
          style: const TextStyle(color: AppColors.textPrimary, fontSize: 14, height: 1.5),
          decoration: const InputDecoration(
            hintText: 'Commencez à rédiger votre contenu de cours ici...'
                ' Vous pouvez ajouter des titres, du gras et des listes.',
            hintStyle: TextStyle(color: AppColors.textHint, fontSize: 13, height: 1.5),
            contentPadding: EdgeInsets.all(14),
            border: InputBorder.none,
          ),
        ),
      ],
    ),
  );

  Widget _toolbar() => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
    child: Row(
      children: [
        _toolbarBtn('B', bold: true),
        _toolbarBtn('I', italic: true),
        const ToolbarDivider(),
        _toolbarIcon(Icons.format_list_bulleted),
        const ToolbarDivider(),
        _toolbarIcon(Icons.link),
      ],
    ),
  );

  Widget _toolbarBtn(String text, {bool bold = false, bool italic = false}) => InkWell(
    onTap: () {},
    borderRadius: BorderRadius.circular(6),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: Text(
        text,
        style: TextStyle(
          color: AppColors.textSecondary,
          fontSize: 15,
          fontWeight: bold ? FontWeight.bold : FontWeight.normal,
          fontStyle: italic ? FontStyle.italic : FontStyle.normal,
        ),
      ),
    ),
  );

  Widget _toolbarIcon(IconData icon) => InkWell(
    onTap: () {},
    borderRadius: BorderRadius.circular(6),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      child: Icon(icon, color: AppColors.textSecondary, size: 18),
    ),
  );
}
