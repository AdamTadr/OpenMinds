import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';
import 'package:open_minds/data/models/formateur_data.dart';
import 'package:open_minds/data/models/session_form_data.dart';
import 'package:open_minds/front/items/card/CustomCard.dart';
import 'package:open_minds/front/items/text/UpperLabel.dart';
import 'package:open_minds/front/items/form/DateTimeBox.dart';
import 'package:open_minds/front/items/badge/BadgeCount.dart';
import 'package:open_minds/front/items/list/AssigneItem.dart';
import 'package:open_minds/front/items/list/DisponibleItem.dart';
import 'package:open_minds/front/items/form/TypeChip.dart';
import 'package:open_minds/front/items/common/ErrorRetry.dart';

class SessionFormCard extends StatefulWidget {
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

  const SessionFormCard({
    super.key,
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
  State<SessionFormCard> createState() => _SessionFormCardState();
}

class _SessionFormCardState extends State<SessionFormCard> {
  Future<void> _pickDate(bool isStart) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    
    final currentDate = isStart ? widget.session.beginingDate : widget.session.endDate;
    // Sécurité pour éviter l'erreur d'assertion si la date est déjà passée
    final firstDate = currentDate.isBefore(today) ? currentDate : today;

    final picked = await showDatePicker(
      context: context,
      initialDate: currentDate,
      firstDate: firstDate,
      lastDate: today.add(const Duration(days: 365 * 3)),
    );
    if (picked != null) {
      setState(() {
        if (isStart) {
          widget.session.beginingDate = picked;
          // Assurer que la fin n'est pas avant le début
          if (widget.session.endDate.isBefore(picked)) {
            widget.session.endDate = picked;
          }
        } else {
          widget.session.endDate = picked;
        }
      });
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

          const UpperLabel('TYPE'),
          const SizedBox(height: 6),
          Row(children: [
            TypeChip(
              label: 'Présentiel',
              selected: !session.isOnline,
              onTap: () {
                setState(() => session.isOnline = false);
                widget.onChanged();
              },
            ),
            const SizedBox(width: 8),
            TypeChip(
              label: 'En ligne',
              selected: session.isOnline,
              onTap: () {
                setState(() => session.isOnline = true);
                widget.onChanged();
              },
            ),
          ]),
          const SizedBox(height: 12),

          Row(children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const UpperLabel('DATE DÉBUT'),
                  const SizedBox(height: 6),
                  GestureDetector(
                    onTap: () => _pickDate(true),
                    child: DateTimeBox(
                        value: _formatDate(session.beginingDate),
                        icon: Icons.calendar_today_outlined),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const UpperLabel('DATE FIN'),
                  const SizedBox(height: 6),
                  GestureDetector(
                    onTap: () => _pickDate(false),
                    child: DateTimeBox(
                        value: _formatDate(session.endDate),
                        icon: Icons.calendar_today_outlined),
                  ),
                ],
              ),
            ),
          ]),
          const SizedBox(height: 12),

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
            ErrorRetry(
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
