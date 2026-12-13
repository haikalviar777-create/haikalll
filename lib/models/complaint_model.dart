import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

enum ComplaintStatus {
  diterima,
  ditindaklanjuti,
  selesai,
}

extension ComplaintStatusX on ComplaintStatus {
  String get label {
    switch (this) {
      case ComplaintStatus.diterima:
        return 'Diterima';
      case ComplaintStatus.ditindaklanjuti:
        return 'Sedang Ditindaklanjuti';
      case ComplaintStatus.selesai:
        return 'Selesai';
    }
  }

  Color get color {
    switch (this) {
      case ComplaintStatus.diterima:
        return AppColors.statusPending;
      case ComplaintStatus.ditindaklanjuti:
        return AppColors.statusProcess;
      case ComplaintStatus.selesai:
        return AppColors.statusDone;
    }
  }
}

class ComplaintModel {
  final String id;
  final String ticketNumber;
  final String userId;
  final String reporterName;
  final String category;
  final String title;
  final String description;
  final String photoName;
  final String location;
  final ComplaintStatus status;
  final String followUpNote;
  final DateTime createdAt;

  const ComplaintModel({
    required this.id,
    required this.ticketNumber,
    required this.userId,
    required this.reporterName,
    required this.category,
    required this.title,
    required this.description,
    required this.photoName,
    required this.location,
    required this.status,
    this.followUpNote = '',
    required this.createdAt,
  });

  ComplaintModel copyWith({
    ComplaintStatus? status,
    String? followUpNote,
  }) {
    return ComplaintModel(
      id: id,
      ticketNumber: ticketNumber,
      userId: userId,
      reporterName: reporterName,
      category: category,
      title: title,
      description: description,
      photoName: photoName,
      location: location,
      status: status ?? this.status,
      followUpNote: followUpNote ?? this.followUpNote,
      createdAt: createdAt,
    );
  }
}
