import 'package:flutter/material.dart';
import '../api/session_api.dart';
import '../models/session_call_participant.dart';

class SessionManagementController extends ChangeNotifier {
  final String sessionId;
  List<SessionCallParticipant> allParticipants = [];
  List<SessionCallParticipant> filteredParticipants = [];
  bool isLoading = true;
  String searchQuery = "";

  SessionManagementController(this.sessionId);

  Future<void> loadParticipants() async {
    isLoading = true;
    notifyListeners();
    
    allParticipants = await SessionApi.getSessionParticipants(sessionId);
    _applyFilter();
    
    isLoading = false;
    notifyListeners();
  }

  Future<bool> updatePresence(int userId, CallStatus status, String note) async {
    String apiStatus = switch (status) {
      CallStatus.signed => 'present',
      CallStatus.absent => 'absent',
      CallStatus.pending => 'pending',
    };

    final success = await SessionApi.updatePresenceStatus(
      idSession: sessionId,
      idUser: userId,
      status: apiStatus,
      note: note,
    );

    if (success) {
      await loadParticipants(); // Recharger la liste pour voir les changements
    }
    return success;
  }

  void setSearchQuery(String query) {
    searchQuery = query;
    _applyFilter();
    notifyListeners();
  }

  void _applyFilter() {
    if (searchQuery.isEmpty) {
      filteredParticipants = List.from(allParticipants);
    } else {
      filteredParticipants = allParticipants.where((p) {
        return p.fullName.toLowerCase().contains(searchQuery.toLowerCase());
      }).toList();
    }
  }
}
