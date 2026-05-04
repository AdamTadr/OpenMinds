import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.darts.dart';

// ══════════════════════════════════════════════════════════════════════════════
// TestWidget – affiche les deux écrans à la suite en scroll vertical
// ══════════════════════════════════════════════════════════════════════════════

class TestWidget extends StatelessWidget {
  const TestWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              _ScreenLabel('Widget 1 – Créer une formation'),
              _CreerFormationContent(),
              Divider(height: 32, thickness: 2, color: AppColors.border),
              _ScreenLabel('Widget 2 – Éditeur de section'),
              _EditerSectionContent(),
              SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

class _ScreenLabel extends StatelessWidget {
  final String text;
  const _ScreenLabel(this.text);

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
    color: AppColors.primaryLight,
    child: Text(
      text,
      style: const TextStyle(
        color: AppColors.primary,
        fontWeight: FontWeight.bold,
        fontSize: 13,
        letterSpacing: 0.5,
      ),
    ),
  );
}

// ══════════════════════════════════════════════════════════════════════════════
// Écran 1 : Créer une formation
// ══════════════════════════════════════════════════════════════════════════════

class CreerFormationScreen extends StatelessWidget {
  const CreerFormationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: AppColors.textPrimary, size: 20),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
      ),
      body: const SingleChildScrollView(
        child: _CreerFormationContent(),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 3,
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.white,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textSecondary,
        selectedFontSize: 11,
        unselectedFontSize: 11,
        elevation: 8,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined),      activeIcon: Icon(Icons.home),      label: 'Accueil'),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart_outlined),  activeIcon: Icon(Icons.bar_chart), label: 'Stats'),
          BottomNavigationBarItem(icon: Icon(Icons.menu_book_outlined),  activeIcon: Icon(Icons.menu_book), label: 'Cours'),
          BottomNavigationBarItem(icon: Icon(Icons.people_outlined),     activeIcon: Icon(Icons.people),    label: 'Sessions'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline),      activeIcon: Icon(Icons.person),    label: 'Profil'),
        ],
      ),
    );
  }
}

class _CreerFormationContent extends StatefulWidget {
  const _CreerFormationContent();

  @override
  State<_CreerFormationContent> createState() => _CreerFormationContentState();
}

class _CreerFormationContentState extends State<_CreerFormationContent> {
  final _titreController = TextEditingController();
  final _descriptionController = TextEditingController();
  String _format = 'Hybride (En ligne + Présentiel)';

  final List<_FormateurData> _assignes = [
    _FormateurData(initiales: 'ML', nom: 'Marie Lambert', couleur: AppColors.primary),
  ];

  final List<_FormateurData> _disponibles = [
    _FormateurData(initiales: 'TD', nom: 'Thomas Dubois', expertise: 'Expertise Générale', couleur: const Color(0xFF4CAF50)),
    _FormateurData(initiales: 'JL', nom: 'Julie Leroy',   expertise: 'Expertise Générale', couleur: const Color(0xFF9C27B0)),
    _FormateurData(initiales: 'PM', nom: 'Paul Martin',   expertise: 'Expertise Générale', couleur: const Color(0xFFFF9800)),
  ];

  final List<_SectionData> _sections = [
    _SectionData(titre: "Chapitre 1 : Posture de l'a...", type: _SectionType.texte),
    _SectionData(titre: 'Vidéo explicative : Les bo...',  type: _SectionType.video),
    _SectionData(titre: 'Quiz d\'évaluation final',        type: _SectionType.quiz),
  ];

  @override
  void dispose() {
    _titreController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _ajouterFormateur(_FormateurData f) => setState(() {
    _disponibles.remove(f);
    _assignes.add(f);
  });

  void _retirerFormateur(_FormateurData f) => setState(() {
    _assignes.remove(f);
    _disponibles.add(f);
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Créer une formation',
            style: TextStyle(color: AppColors.textPrimary, fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),

          _sectionHeader('INFORMATIONS GÉNÉRALES'),
          const SizedBox(height: 12),
          _infoGeneralesCard(),
          const SizedBox(height: 24),

          _sectionHeader('PROGRAMMATION DES SESSIONS'),
          const SizedBox(height: 12),
          _sessionCard(),
          const SizedBox(height: 12),
          _DashedButton(label: '+ Ajouter une session', onTap: () {}),
          const SizedBox(height: 24),

          _sectionHeader('STRUCTURE DE LA FORMATION'),
          const SizedBox(height: 12),
          _structureCard(),
          const SizedBox(height: 12),
          _DashedButton(label: '+ Ajouter une section', onTap: () {}),
        ],
      ),
    );
  }

  Widget _sectionHeader(String title) => Text(
    title,
    style: const TextStyle(color: AppColors.primary, fontSize: 13, fontWeight: FontWeight.bold, letterSpacing: 1.1),
  );

  Widget _infoGeneralesCard() => _Card(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _FieldLabel('Titre de la formation *'),
        const SizedBox(height: 6),
        _InputField(controller: _titreController, hint: 'Ex: Accueil des nouveaux bénévoles'),
        const SizedBox(height: 16),
        const _FieldLabel('Format de la formation'),
        const SizedBox(height: 6),
        _DropdownField(
          value: _format,
          items: const ['Hybride (En ligne + Présentiel)', 'En ligne', 'Présentiel'],
          onChanged: (v) => setState(() => _format = v!),
        ),
        const SizedBox(height: 16),
        const _FieldLabel('Description courte'),
        const SizedBox(height: 6),
        _InputField(hint: 'Objectifs et résumé de la formation...', maxLines: 4),
      ],
    ),
  );

  Widget _sessionCard() => _Card(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Text('Session #1', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
            const Spacer(),
            IconButton(
              icon: const Icon(Icons.delete_outline, color: AppColors.error),
              onPressed: () {},
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const _UpperLabel('DATE'),
        const SizedBox(height: 6),
        const _DateTimeBox(value: '15/05/2026', icon: Icons.calendar_today_outlined),
        const SizedBox(height: 12),
        Row(
          children: const [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                _UpperLabel('DÉBUT'),
                SizedBox(height: 6),
                _DateTimeBox(value: '09:00', icon: Icons.access_time),
              ]),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                _UpperLabel('FIN'),
                SizedBox(height: 6),
                _DateTimeBox(value: '12:00', icon: Icons.access_time),
              ]),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Row(children: [
          const _UpperLabel('FORMATEURS ASSIGNÉS'),
          const SizedBox(width: 8),
          _Badge(count: _assignes.length, color: AppColors.primary, bg: AppColors.primaryLight),
        ]),
        const SizedBox(height: 10),
        ..._assignes.map((f) => _AssigneItem(formateur: f, onRetirer: () => _retirerFormateur(f))),
        if (_disponibles.isNotEmpty) ...[
          const SizedBox(height: 12),
          const _UpperLabel('AJOUTER UN FORMATEUR'),
          const SizedBox(height: 10),
          ..._disponibles.map((f) => _DisponibleItem(formateur: f, onAjouter: () => _ajouterFormateur(f))),
        ],
      ],
    ),
  );

  Widget _structureCard() => _Card(
    padding: EdgeInsets.zero,
    child: Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(children: [
            const _UpperLabel('LISTE DES SECTIONS'),
            const Spacer(),
            _Badge(count: _sections.length, color: AppColors.textSecondary, bg: AppColors.surface, bordered: true),
          ]),
        ),
        const Divider(height: 1, color: AppColors.border),
        ...List.generate(_sections.length, (i) => Column(children: [
          _SectionItem(section: _sections[i], onEdit: () {}, onDelete: () {}),
          if (i < _sections.length - 1) const Divider(height: 1, color: AppColors.border),
        ])),
      ],
    ),
  );
}

// ══════════════════════════════════════════════════════════════════════════════
// Écran 2 : Éditeur de section
// ══════════════════════════════════════════════════════════════════════════════

class EditerSectionScreen extends StatelessWidget {
  const EditerSectionScreen({super.key});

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
              decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
              child: const Icon(Icons.arrow_back_ios_new, color: AppColors.white, size: 16),
            ),
          ),
        ),
        title: const Text(
          'Éditeur de section',
          style: TextStyle(color: AppColors.textPrimary, fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
      body: const SingleChildScrollView(
        child: _EditerSectionContent(),
      ),
    );
  }
}

enum _TypeContenu { texte, video, quiz }

class _EditerSectionContent extends StatefulWidget {
  const _EditerSectionContent();

  @override
  State<_EditerSectionContent> createState() => _EditerSectionContentState();
}

class _EditerSectionContentState extends State<_EditerSectionContent> {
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
      Expanded(child: _typeButton(_TypeContenu.texte, Icons.subject,              'Texte')),
      const SizedBox(width: 10),
      Expanded(child: _typeButton(_TypeContenu.video, Icons.videocam_outlined,    'Vidéo')),
      const SizedBox(width: 10),
      Expanded(child: _typeButton(_TypeContenu.quiz,  Icons.check_circle_outline, 'Quiz')),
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
        const _ToolbarDivider(),
        _toolbarIcon(Icons.format_list_bulleted),
        const _ToolbarDivider(),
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

// ══════════════════════════════════════════════════════════════════════════════
// Modèles de données
// ══════════════════════════════════════════════════════════════════════════════

class _FormateurData {
  final String initiales;
  final String nom;
  final String expertise;
  final Color couleur;
  _FormateurData({required this.initiales, required this.nom, this.expertise = '', required this.couleur});
}

enum _SectionType { texte, video, quiz }

class _SectionData {
  final String titre;
  final _SectionType type;
  _SectionData({required this.titre, required this.type});
}

// ══════════════════════════════════════════════════════════════════════════════
// Widgets réutilisables
// ══════════════════════════════════════════════════════════════════════════════

class _Card extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  const _Card({required this.child, this.padding});

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: padding ?? const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: AppColors.border),
    ),
    child: child,
  );
}

class _FieldLabel extends StatelessWidget {
  final String text;
  const _FieldLabel(this.text);

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: const TextStyle(color: AppColors.textSecondary, fontSize: 13, fontWeight: FontWeight.w500),
  );
}

class _UpperLabel extends StatelessWidget {
  final String text;
  const _UpperLabel(this.text);

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: const TextStyle(color: AppColors.textSecondary, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.0),
  );
}

class _InputField extends StatelessWidget {
  final TextEditingController? controller;
  final String hint;
  final int maxLines;
  const _InputField({this.controller, this.hint = '', this.maxLines = 1});

  @override
  Widget build(BuildContext context) => TextField(
    controller: controller,
    maxLines: maxLines,
    style: const TextStyle(color: AppColors.textPrimary, fontSize: 14),
    decoration: InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: AppColors.textHint, fontSize: 14),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.border)),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.primary)),
      filled: true,
      fillColor: AppColors.white,
    ),
  );
}

class _DropdownField extends StatelessWidget {
  final String value;
  final List<String> items;
  final void Function(String?) onChanged;
  const _DropdownField({required this.value, required this.items, required this.onChanged});

  @override
  Widget build(BuildContext context) => DropdownButtonFormField<String>(
    initialValue: value,
    items: items.map((item) => DropdownMenuItem(value: item, child: Text(item, style: const TextStyle(fontSize: 14)))).toList(),
    onChanged: onChanged,
    style: const TextStyle(color: AppColors.textPrimary, fontSize: 14),
    decoration: InputDecoration(
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.border)),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.primary)),
      filled: true,
      fillColor: AppColors.white,
    ),
  );
}

class _DateTimeBox extends StatelessWidget {
  final String value;
  final IconData icon;
  const _DateTimeBox({required this.value, required this.icon});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
    decoration: BoxDecoration(border: Border.all(color: AppColors.border), borderRadius: BorderRadius.circular(8)),
    child: Row(children: [
      Text(value, style: const TextStyle(color: AppColors.textPrimary, fontSize: 14)),
      const Spacer(),
      Icon(icon, color: AppColors.textSecondary, size: 18),
    ]),
  );
}

class _Badge extends StatelessWidget {
  final int count;
  final Color color;
  final Color bg;
  final bool bordered;
  const _Badge({required this.count, required this.color, required this.bg, this.bordered = false});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(12),
      border: bordered ? Border.all(color: AppColors.border) : null,
    ),
    child: Text('$count', style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.bold)),
  );
}

class _Avatar extends StatelessWidget {
  final String initiales;
  final Color couleur;
  const _Avatar({required this.initiales, required this.couleur});

  @override
  Widget build(BuildContext context) => Container(
    width: 36,
    height: 36,
    decoration: BoxDecoration(color: couleur, shape: BoxShape.circle),
    child: Center(
      child: Text(initiales, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
    ),
  );
}

class _AssigneItem extends StatelessWidget {
  final _FormateurData formateur;
  final VoidCallback onRetirer;
  const _AssigneItem({required this.formateur, required this.onRetirer});

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 8),
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    decoration: BoxDecoration(color: AppColors.primaryPale, borderRadius: BorderRadius.circular(10)),
    child: Row(children: [
      _Avatar(initiales: formateur.initiales, couleur: formateur.couleur),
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

class _DisponibleItem extends StatelessWidget {
  final _FormateurData formateur;
  final VoidCallback onAjouter;
  const _DisponibleItem({required this.formateur, required this.onAjouter});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Row(children: [
      _Avatar(initiales: formateur.initiales, couleur: formateur.couleur),
      const SizedBox(width: 10),
      Expanded(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(formateur.nom, style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.textPrimary, fontSize: 14)),
          Text(formateur.expertise, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
        ]),
      ),
      GestureDetector(
        onTap: onAjouter,
        child: Container(
          width: 32,
          height: 32,
          decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
          child: const Icon(Icons.add, color: AppColors.white, size: 18),
        ),
      ),
    ]),
  );
}

class _SectionItem extends StatelessWidget {
  final _SectionData section;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  const _SectionItem({required this.section, required this.onEdit, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    final (Color tagBg, Color tagColor, IconData tagIcon, String tagLabel) = switch (section.type) {
      _SectionType.video => (AppColors.secondaryPale, AppColors.secondary,     Icons.play_circle_outline,  'Vidéo'),
      _SectionType.quiz  => (const Color(0xFFE8F5E9), AppColors.success,       Icons.check_circle_outline, 'Quiz'),
      _SectionType.texte => (AppColors.surface,        AppColors.textSecondary, Icons.subject,              'Texte'),
    };

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      child: Row(children: [
        const Icon(Icons.drag_indicator, color: AppColors.textHint, size: 20),
        const SizedBox(width: 8),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(
              section.titre,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(color: tagBg, borderRadius: BorderRadius.circular(6)),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Icon(tagIcon, color: tagColor, size: 12),
                const SizedBox(width: 4),
                Text(tagLabel, style: TextStyle(color: tagColor, fontSize: 11, fontWeight: FontWeight.w600)),
              ]),
            ),
          ]),
        ),
        IconButton(
          icon: const Icon(Icons.edit_outlined, color: AppColors.textSecondary, size: 18),
          onPressed: onEdit,
          constraints: const BoxConstraints(),
          padding: const EdgeInsets.all(6),
        ),
        IconButton(
          icon: const Icon(Icons.delete_outline, color: AppColors.textSecondary, size: 18),
          onPressed: onDelete,
          constraints: const BoxConstraints(),
          padding: const EdgeInsets.all(6),
        ),
      ]),
    );
  }
}

class _DashedButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _DashedButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: CustomPaint(
      painter: _DashedBorderPainter(),
      child: SizedBox(
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: Center(
            child: Text(label, style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600, fontSize: 14)),
          ),
        ),
      ),
    ),
  );
}

class _DashedBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primary
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    final path = Path()
      ..addRRect(RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, size.height),
        const Radius.circular(10),
      ));

    for (final metric in path.computeMetrics()) {
      double distance = 0;
      while (distance < metric.length) {
        canvas.drawPath(metric.extractPath(distance, distance + 8), paint);
        distance += 13;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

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
