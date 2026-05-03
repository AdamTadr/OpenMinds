import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.darts.dart';

enum _TypeContenu { texte, video, quiz }

class EditerSectionScreen extends StatefulWidget {
  const EditerSectionScreen({super.key});

  @override
  State<EditerSectionScreen> createState() => _EditerSectionScreenState();
}

class _EditerSectionScreenState extends State<EditerSectionScreen> {
  final _titreController = TextEditingController();
  final _contenuController = TextEditingController();
  _TypeContenu _typeSelectionne = _TypeContenu.texte;

  @override
  void dispose() {
    _titreController.dispose();
    _contenuController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(10),
          child: GestureDetector(
            onTap: () => Navigator.of(context).maybePop(),
            child: Container(
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.arrow_back_ios_new, color: AppColors.white, size: 16),
            ),
          ),
        ),
        title: const Text(
          'Éditeur de section',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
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
      ),
    );
  }

  // ── Label de section ────────────────────────────────────────────────────────

  Widget _label(String text) => Text(
    text,
    style: const TextStyle(
      color: AppColors.primaryDark,
      fontSize: 15,
      fontWeight: FontWeight.bold,
    ),
  );

  // ── Champ titre ─────────────────────────────────────────────────────────────

  Widget _titreField() => TextField(
    controller: _titreController,
    style: const TextStyle(color: AppColors.textPrimary, fontSize: 14),
    decoration: InputDecoration(
      hintText: "Ex: Chapitre 1 - Posture de l'accompagnant",
      hintStyle: const TextStyle(color: AppColors.textHint, fontSize: 14),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      filled: true,
      fillColor: AppColors.white,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: AppColors.primary),
      ),
    ),
  );

  // ── Sélecteur de type ───────────────────────────────────────────────────────

  Widget _typeSelector() => Row(
    children: [
      Expanded(child: _typeButton(_TypeContenu.texte,  Icons.subject,         'Texte')),
      const SizedBox(width: 10),
      Expanded(child: _typeButton(_TypeContenu.video,  Icons.videocam_outlined, 'Vidéo')),
      const SizedBox(width: 10),
      Expanded(child: _typeButton(_TypeContenu.quiz,   Icons.check_circle_outline, 'Quiz')),
    ],
  );

  Widget _typeButton(_TypeContenu type, IconData icon, String label) {
    final selected = _typeSelectionne == type;
    return GestureDetector(
      onTap: () => setState(() => _typeSelectionne = type),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: selected ? AppColors.primaryLight : AppColors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.border,
            width: selected ? 1.5 : 1,
          ),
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

  // ── Éditeur de contenu ──────────────────────────────────────────────────────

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
        const _ToolbarDivider(),
        _toolbarIcon(Icons.format_list_bulleted),
        const _ToolbarDivider(),
        _toolbarIcon(Icons.link),
      ],
    ),
  );

  Widget _toolbarBtn(String text, {bool bold = false, bool italic = false}) =>
    InkWell(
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

// ── Séparateur de toolbar ───────────────────────────────────────────────────

class _ToolbarDivider extends StatelessWidget {
  const _ToolbarDivider();

  @override
  Widget build(BuildContext context) => Container(
    width: 1,
    height: 18,
    margin: const EdgeInsets.symmetric(horizontal: 4),
    color: AppColors.border,
  );
}
