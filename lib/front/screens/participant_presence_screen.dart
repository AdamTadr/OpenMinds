import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';
import 'package:open_minds/data/models/session_call_participant.dart';
import 'package:open_minds/front/items/button/PrimaryButton.dart';
import 'package:open_minds/front/items/common/avatar.dart';
import 'package:open_minds/front/items/navigation/BackHeader.dart';

class ParticipantPresenceScreen extends StatefulWidget {
  final SessionCallParticipant participant;
  final Function(CallStatus status, String note) onValidate;

  const ParticipantPresenceScreen({
    super.key,
    required this.participant,
    required this.onValidate,
  });

  @override
  State<ParticipantPresenceScreen> createState() => _ParticipantPresenceScreenState();
}

class _ParticipantPresenceScreenState extends State<ParticipantPresenceScreen> {
  late CallStatus _selectedStatus;
  final TextEditingController _noteController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _selectedStatus = widget.participant.status;
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9FB),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: BackHeader(
                title: "Fiche de présence",
                onBack: () => Navigator.pop(context),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    const SizedBox(height: 32),
                    Avatar(
                      initiales: widget.participant.initials,
                      couleur: AppColors.primary.withValues(alpha: 0.1),
                      picturePath: widget.participant.picturePath,
                      size: 120,
                    ),
                    const SizedBox(height: 24),
                    Text(
                      widget.participant.fullName,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                        color: AppColors.sessionDarkBlue,
                      ),
                    ),
                    Text(
                      widget.participant.role,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Color(0xFF6B7280),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      "Inscrit le 12 Avril 2026", // Placeholder or date from DB if available
                      style: TextStyle(
                        fontSize: 13,
                        color: Color(0xFF9CA3AF),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 48),
                    _buildSectionLabel("DÉFINIR LE STATUT"),
                    const SizedBox(height: 12),
                    _buildStatusOption(
                      icon: Icons.check_circle_outline,
                      label: "Marquer Présent",
                      status: CallStatus.signed,
                    ),
                    _buildStatusOption(
                      icon: Icons.cancel_outlined,
                      label: "Marquer Absent",
                      status: CallStatus.absent,
                    ),
                    _buildStatusOption(
                      icon: Icons.access_time,
                      label: "En attente (Non défini)",
                      status: CallStatus.pending,
                    ),
                    const SizedBox(height: 32),
                    _buildSectionLabel("NOTE POUR LE FORMATEUR (OPTIONNEL)"),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _noteController,
                      maxLines: 4,
                      decoration: InputDecoration(
                        hintText: "Ajouter un commentaire (ex: arrivé en retard, absence prévenue...)",
                        hintStyle: const TextStyle(color: Color(0xFF9CA3AF), fontSize: 14),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(color: Colors.grey.shade200),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(color: Colors.grey.shade200),
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
              child: primary_button(
                text: "Valider et retourner à la liste",
                color: AppColors.primary,
                onPressed: () {
                  widget.onValidate(_selectedStatus, _noteController.text);
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionLabel(String label) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w800,
          color: Color(0xFF9CA3AF),
          letterSpacing: 1,
        ),
      ),
    );
  }

  Widget _buildStatusOption({
    required IconData icon,
    required String label,
    required CallStatus status,
  }) {
    final bool isSelected = _selectedStatus == status;
    return GestureDetector(
      onTap: () => setState(() => _selectedStatus = status),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFF3F4F6) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppColors.sessionDarkBlue : Colors.grey.shade200,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected ? AppColors.sessionDarkBlue : const Color(0xFF9CA3AF),
              size: 22,
            ),
            const SizedBox(width: 16),
            Text(
              label,
              style: TextStyle(
                fontSize: 15,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                color: isSelected ? AppColors.sessionDarkBlue : const Color(0xFF6B7280),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
