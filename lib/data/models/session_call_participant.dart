import 'package:flutter/material.dart';

enum CallStatus { signed, pending, absent }

class SessionCallParticipant {
  final int id;
  final String name;
  final String firstname;
  final String role;
  final CallStatus status;
  final String? picturePath;

  const SessionCallParticipant({
    required this.id,
    required this.name,
    required this.firstname,
    required this.role,
    required this.status,
    this.picturePath,
  });

  String get fullName => "$firstname $name";
  String get initials => "${firstname.isNotEmpty ? firstname[0] : ''}${name.isNotEmpty ? name[0] : ''}".toUpperCase();

  factory SessionCallParticipant.fromJson(Map<String, dynamic> json) {
    final String rawStatus = json['status'] ?? 'pending';
    final String note = json['note'] ?? '';
    
    CallStatus status = CallStatus.pending;
    if (rawStatus == 'present' || note == 'signed') {
      status = CallStatus.signed;
    } else if (rawStatus == 'absent') {
      status = CallStatus.absent;
    }

    return SessionCallParticipant(
      id: int.tryParse(json['id'].toString()) ?? 0,
      name: json['name'] ?? '',
      firstname: json['firstname'] ?? '',
      role: json['roleName'] ?? 'Bénévole',
      status: status,
      picturePath: json['picturePath'],
    );
  }
}
