import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';
import 'package:open_minds/data/api/formateur_service.dart';
import 'package:open_minds/data/api/formation_service.dart';
import 'package:open_minds/data/models/formateur_data.dart';
import 'package:open_minds/data/models/section_data.dart';
import 'package:open_minds/data/models/session_form_data.dart';
import 'package:open_minds/data/enums/section_type.dart';
import 'package:open_minds/front/items/list/AssigneItem.dart';
import 'package:open_minds/front/items/badge/BadgeCount.dart';
import 'package:open_minds/front/items/card/CustomCard.dart';
import 'package:open_minds/front/items/button/DashedButton.dart';
import 'package:open_minds/front/items/form/DateTimeBox.dart';
import 'package:open_minds/front/items/list/DisponibleItem.dart';
import 'package:open_minds/front/items/form/DropdownField.dart';
import 'package:open_minds/front/items/text/FieldLabel.dart';
import 'package:open_minds/front/items/form/InputField.dart';
import 'package:open_minds/front/items/list/SectionItem.dart';
import 'package:open_minds/front/items/text/UpperLabel.dart';

class CreerFormationContent extends StatefulWidget {
  const CreerFormationContent({super.key});

  @override
  State<CreerFormationContent> createState() => _CreerFormationContentState();
}

class _CreerFormationContentState extends State<CreerFormationContent> {
  // ── Formulaire ─────────────────────────────────────────────────────────────
  final _titreController = TextEditingController();
  final _descriptionController = TextEditingController();
  String _format = 'Hybride (En ligne + Présentiel)';

  // ── Sessions (en mémoire) ──────────────────────────────────────────────────
  final List<SessionFormData> _sessions = [SessionFormData()];

  // ── Sections (chargées depuis l'API plus tard) ─────────────────────────────
  final List<SectionData> _sections = [];

  // ── Formateurs depuis l'API ────────────────────────────────────────────────
  List<FormateurData> _tousLesFormateurs = [];
  bool _loadingFormateurs = true;
  String? _errorFormateurs;

  // ── État sauvegarde ────────────────────────────────────────────────────────
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _loadFormateurs();
  }

  Future<void> _loadFormateurs() async {
    setState(() {
      _loadingFormateurs = true;
      _errorFormateurs = null;
    });
    try {
      final formateurs = await FormateurService.getFormateurs();
      setState(() {
        _tousLesFormateurs = formateurs;
        _loadingFormateurs = false;
      });
    } catch (e) {
      setState(() {
        _errorFormateurs = e.toString();
        _loadingFormateurs = false;
      });
    }
  }

  @override
  void dispose() {
    _titreController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  // ── Helpers formateurs ─────────────────────────────────────────────────────

  /// Retourne les formateurs non encore assignés à une session donnée
  List<FormateurData> _disponiblesPour(SessionFormData session) {
    final assignesIds = session.formateursAssignes.map((f) => f.id).toSet();
    return _tousLesFormateurs.where((f) => !assignesIds.contains(f.id)).toList();
  }

  void _ajouterFormateur(SessionFormData session, FormateurData f) =>
      setState(() => session.formateursAssignes.add(f));

  void _retirerFormateur(SessionFormData session, FormateurData f) =>
      setState(() => session.formateursAssignes.remove(f));

  void _ajouterSession() =>
      setState(() => _sessions.add(SessionFormData()));

  void _supprimerSession(int index) {
    if (_sessions.length <= 1) return; // garder au moins une session
    setState(() => _sessions.removeAt(index));
  }

  // ── Sauvegarde ─────────────────────────────────────────────────────────────
  Future<void> _sauvegarder() async {
    final titre = _titreController.text.trim();
    if (titre.isEmpty) {
      _showSnack('Le titre de la formation est obligatoire.', isError: true);
      return;
    }

    setState(() => _saving = true);
    try {
      final idFormation = await FormationService.creerFormationComplete(
        titre: titre,
        description: _descriptionController.text.trim(),
        format: _format,
        sessions: _sessions,
      );
      _showSnack('Formation créée avec succès (id: $idFormation) ✅');
      // Réinitialiser le formulaire
      setState(() {
        _titreController.clear();
        _descriptionController.clear();
        _format = 'Hybride (En ligne + Présentiel)';
        _sessions
          ..clear()
          ..add(SessionFormData());
        _sections.clear();
      });
    } catch (e) {
      _showSnack(e.toString(), isError: true);
    } finally {
      setState(() => _saving = false);
    }
  }

  void _showSnack(String message, {bool isError = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(message),
      backgroundColor: isError ? AppColors.error : AppColors.primary,
    ));
  }

  // ── UI ─────────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Créer une formation',
            style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 26,
                fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),

          _sectionHeader('INFORMATIONS GÉNÉRALES'),
          const SizedBox(height: 12),
          _infoGeneralesCard(),
          const SizedBox(height: 24),

          _sectionHeader('PROGRAMMATION DES SESSIONS'),
          const SizedBox(height: 12),
          ..._buildSessionCards(),
          const SizedBox(height: 12),
          DashedButton(label: '+ Ajouter une session', onTap: _ajouterSession),
          const SizedBox(height: 24),

          _sectionHeader('STRUCTURE DE LA FORMATION'),
          const SizedBox(height: 12),
          _structureCard(),
          const SizedBox(height: 12),
          DashedButton(label: '+ Ajouter une section', onTap: () {}),
          const SizedBox(height: 32),

          // ── Bouton Sauvegarder ──────────────────────────────────────────
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _saving ? null : _sauvegarder,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
                elevation: 0,
              ),
              child: _saving
                  ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                    color: Colors.white, strokeWidth: 2),
              )
                  : const Text(
                'Sauvegarder la formation',
                style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 15),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionHeader(String title) => Text(
    title,
    style: const TextStyle(
        color: AppColors.primary,
        fontSize: 13,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.1),
  );

  // ── Infos générales ────────────────────────────────────────────────────────
  Widget _infoGeneralesCard() => CustomCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const FieldLabel('Titre de la formation *'),
        const SizedBox(height: 6),
        InputField(
            controller: _titreController,
            hint: 'Ex: Accueil des nouveaux bénévoles'),
        const SizedBox(height: 16),
        const FieldLabel('Format de la formation'),
        const SizedBox(height: 6),
        DropdownField(
          value: _format,
          items: const [
            'Hybride (En ligne + Présentiel)',
            'En ligne',
            'Présentiel',
          ],
          onChanged: (v) => setState(() => _format = v!),
        ),
        const SizedBox(height: 16),
        const FieldLabel('Description courte'),
        const SizedBox(height: 6),
        InputField(
            controller: _descriptionController,
            hint: 'Objectifs et résumé de la formation...',
            maxLines: 4),
      ],
    ),
  );

  // ── Sessions ───────────────────────────────────────────────────────────────
  List<Widget> _buildSessionCards() {
    return List.generate(_sessions.length, (i) {
      final session = _sessions[i];
      return Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: _SessionCard(
          index: i,
          session: session,
          disponibles: _loadingFormateurs
              ? null
              : _errorFormateurs != null
              ? []
              : _disponiblesPour(session),
          loadingFormateurs: _loadingFormateurs,
          errorFormateurs: _errorFormateurs,
          onRetryFormateurs: _loadFormateurs,
          onAjouter: (f) => _ajouterFormateur(session, f),
          onRetirer: (f) => _retirerFormateur(session, f),
          onDelete: _sessions.length > 1 ? () => _supprimerSession(i) : null,
          onChanged: () => setState(() {}),
        ),
      );
    });
  }

  // ── Structure ──────────────────────────────────────────────────────────────
  Widget _structureCard() {
    if (_sections.isEmpty) {
      return CustomCard(
        child: const Center(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Aucune section — appuyez sur "+ Ajouter une section"',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      );
    }

    return CustomCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(children: [
              const UpperLabel('LISTE DES SECTIONS'),
              const Spacer(),
              BadgeCount(
                  count: _sections.length,
                  color: AppColors.textSecondary,
                  bg: AppColors.surface,
                  bordered: true),
            ]),
          ),
          const Divider(height: 1, color: AppColors.border),
          ...List.generate(
            _sections.length,
                (i) => Column(children: [
              SectionItem(
                  section: _sections[i], onEdit: () {}, onDelete: () {}),
              if (i < _sections.length - 1)
                const Divider(height: 1, color: AppColors.border),
            ]),
          ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// Widget isolé pour une session (évite de rebuilder tout le parent)
// ═══════════════════════════════════════════════════════════════════════════════
class _SessionCard extends StatefulWidget {
  final int index;
  final SessionFormData session;
  final List<FormateurData>? disponibles;
  final bool loadingFormateurs;
  final String? errorFormateurs;
  final VoidCallback onRetryFormateurs;
  final void Function(FormateurData) onAjouter;
  final void Function(FormateurData) onRetirer;
  final VoidCallback? onDelete;
  final VoidCallback onChanged;

  const _SessionCard({
    required this.index,
    required this.session,
    required this.disponibles,
    required this.loadingFormateurs,
    required this.errorFormateurs,
    required this.onRetryFormateurs,
    required this.onAjouter,
    required this.onRetirer,
    required this.onDelete,
    required this.onChanged,
  });

  @override
  State<_SessionCard> createState() => _SessionCardState();
}

class _SessionCardState extends State<_SessionCard> {
  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: widget.session.date,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365 * 3)),
    );
    if (picked != null) {
      setState(() => widget.session.date = picked);
      widget.onChanged();
    }
  }

  Future<void> _pickTime(bool isStart) async {
    final initial = _parseTime(isStart ? widget.session.startTime : widget.session.endTime);
    final picked = await showTimePicker(context: context, initialTime: initial);
    if (picked != null) {
      final formatted =
          '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
      setState(() {
        if (isStart) {
          widget.session.startTime = formatted;
        } else {
          widget.session.endTime = formatted;
        }
      });
      widget.onChanged();
    }
  }

  TimeOfDay _parseTime(String t) {
    final parts = t.split(':');
    return TimeOfDay(
        hour: int.tryParse(parts[0]) ?? 9,
        minute: int.tryParse(parts.length > 1 ? parts[1] : '0') ?? 0);
  }

  String _formatDate(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';

  @override
  Widget build(BuildContext context) {
    final session = widget.session;

    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── En-tête session ──────────────────────────────────────────────
          Row(children: [
            Text(
              'Session #${widget.index + 1}',
              style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary),
            ),
            const Spacer(),
            if (widget.onDelete != null)
              IconButton(
                icon: const Icon(Icons.delete_outline, color: AppColors.error),
                onPressed: widget.onDelete,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
          ]),
          const SizedBox(height: 16),

          // ── Type ────────────────────────────────────────────────────────
          const UpperLabel('TYPE'),
          const SizedBox(height: 6),
          Row(children: [
            _TypeChip(
              label: 'Présentiel',
              selected: !session.isOnline,
              onTap: () => setState(() => session.isOnline = false),
            ),
            const SizedBox(width: 8),
            _TypeChip(
              label: 'En ligne',
              selected: session.isOnline,
              onTap: () => setState(() => session.isOnline = true),
            ),
          ]),
          const SizedBox(height: 12),

          // ── Date ─────────────────────────────────────────────────────────
          const UpperLabel('DATE'),
          const SizedBox(height: 6),
          GestureDetector(
            onTap: _pickDate,
            child: DateTimeBox(
                value: _formatDate(session.date),
                icon: Icons.calendar_today_outlined),
          ),
          const SizedBox(height: 12),

          // ── Début / Fin ───────────────────────────────────────────────────
          Row(children: [
            Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const UpperLabel('DÉBUT'),
                    const SizedBox(height: 6),
                    GestureDetector(
                      onTap: () => _pickTime(true),
                      child: DateTimeBox(
                          value: session.startTime,
                          icon: Icons.access_time),
                    ),
                  ]),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const UpperLabel('FIN'),
                    const SizedBox(height: 6),
                    GestureDetector(
                      onTap: () => _pickTime(false),
                      child: DateTimeBox(
                          value: session.endTime,
                          icon: Icons.access_time),
                    ),
                  ]),
            ),
          ]),
          const SizedBox(height: 20),

          // ── Formateurs assignés ───────────────────────────────────────────
          Row(children: [
            const UpperLabel('FORMATEURS ASSIGNÉS'),
            const SizedBox(width: 8),
            BadgeCount(
                count: session.formateursAssignes.length,
                color: AppColors.primary,
                bg: AppColors.primaryLight),
          ]),
          const SizedBox(height: 10),

          if (session.formateursAssignes.isEmpty)
            const Padding(
              padding: EdgeInsets.only(bottom: 8),
              child: Text('Aucun formateur assigné',
                  style: TextStyle(
                      color: AppColors.textSecondary, fontSize: 13)),
            )
          else
            ...session.formateursAssignes.map((f) => AssigneItem(
                formateur: f, onRetirer: () => widget.onRetirer(f))),

          // ── Formateurs disponibles ────────────────────────────────────────
          const SizedBox(height: 12),
          const UpperLabel('AJOUTER UN FORMATEUR'),
          const SizedBox(height: 10),

          if (widget.loadingFormateurs)
            const Center(
                child: Padding(
                  padding: EdgeInsets.all(12),
                  child: CircularProgressIndicator(strokeWidth: 2),
                ))
          else if (widget.errorFormateurs != null)
            _ErrorRetry(
              message: 'Impossible de charger les formateurs.',
              onRetry: widget.onRetryFormateurs,
            )
          else if ((widget.disponibles ?? []).isEmpty)
              const Text('Tous les formateurs sont déjà assignés.',
                  style: TextStyle(color: AppColors.textSecondary, fontSize: 13))
            else
              ...(widget.disponibles ?? []).map((f) => DisponibleItem(
                  formateur: f, onAjouter: () => widget.onAjouter(f))),
        ],
      ),
    );
  }
}

// ── Chip Présentiel / En ligne ─────────────────────────────────────────────────
class _TypeChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _TypeChip(
      {required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : AppColors.surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
              color: selected ? AppColors.primary : AppColors.border,
              width: 1.5),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : AppColors.textSecondary,
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}

// ── Widget erreur + retry ──────────────────────────────────────────────────────
class _ErrorRetry extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorRetry({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Expanded(
          child: Text(message,
              style: const TextStyle(color: AppColors.error, fontSize: 13))),
      TextButton(
        onPressed: onRetry,
        child: const Text('Réessayer',
            style: TextStyle(color: AppColors.primary)),
      ),
    ]);
  }
}