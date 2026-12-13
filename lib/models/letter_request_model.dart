import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

enum LetterStatus {
  menungguVerifikasi,
  sedangDiproses,
  perluPerbaikan,
  disetujui,
  selesai,
}

extension LetterStatusX on LetterStatus {
  String get label {
    switch (this) {
      case LetterStatus.menungguVerifikasi:
        return 'Menunggu Verifikasi';
      case LetterStatus.sedangDiproses:
        return 'Sedang Diproses';
      case LetterStatus.perluPerbaikan:
        return 'Perlu Perbaikan';
      case LetterStatus.disetujui:
        return 'Disetujui';
      case LetterStatus.selesai:
        return 'Selesai';
    }
  }

  Color get color {
    switch (this) {
      case LetterStatus.menungguVerifikasi:
        return AppColors.statusPending;
      case LetterStatus.sedangDiproses:
        return AppColors.statusProcess;
      case LetterStatus.perluPerbaikan:
        return AppColors.statusRevision;
      case LetterStatus.disetujui:
        return AppColors.statusApproved;
      case LetterStatus.selesai:
        return AppColors.statusDone;
    }
  }

  int get stepIndex {
    switch (this) {
      case LetterStatus.menungguVerifikasi:
        return 0;
      case LetterStatus.sedangDiproses:
        return 1;
      case LetterStatus.perluPerbaikan:
        return 1;
      case LetterStatus.disetujui:
        return 2;
      case LetterStatus.selesai:
        return 3;
    }
  }
}

class LetterRequestModel {
  final String id;
  final String trackingNumber;
  final String userId;
  final String fullName;
  final String nikMasked;
  final String address;
  final String letterType;
  final String purpose;
  final String documentName;
  final bool documentVerified;
  final LetterStatus status;
  final String adminNote;
  final DateTime createdAt;

  const LetterRequestModel({
    required this.id,
    required this.trackingNumber,
    required this.userId,
    required this.fullName,
    required this.nikMasked,
    required this.address,
    required this.letterType,
    required this.purpose,
    required this.documentName,
    this.documentVerified = false,
    required this.status,
    this.adminNote = '',
    required this.createdAt,
  });

  LetterRequestModel copyWith({
    LetterStatus? status,
    bool? documentVerified,
    String? adminNote,
  }) {
    return LetterRequestModel(
      id: id,
      trackingNumber: trackingNumber,
      userId: userId,
      fullName: fullName,
      nikMasked: nikMasked,
      address: address,
      letterType: letterType,
      purpose: purpose,
      documentName: documentName,
      documentVerified: documentVerified ?? this.documentVerified,
      status: status ?? this.status,
      adminNote: adminNote ?? this.adminNote,
      createdAt: createdAt,
    );
  }
}
