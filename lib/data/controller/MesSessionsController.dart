import 'package:flutter/material.dart';
import 'package:open_minds/data/api/session_api.dart';
import 'package:open_minds/data/models/session_data.dart';

class MesSessionsController extends ChangeNotifier {
  List<SessionData> todaySessions = [];
  List<SessionData> upcomingSessions = [];
  List<SessionData> finishedSessions = [];
  bool isLoading = true;
  String? errorMessage;

  Future<void> loadSessions() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final results = await SessionApi.getSessions();
      todaySessions = results['today'] ?? [];
      upcomingSessions = results['upcoming'] ?? [];
      finishedSessions = results['finished'] ?? [];
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
