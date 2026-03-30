
import 'package:flutter/material.dart';
import 'package:sparkle/core/utils/date_formatter.dart';

enum RecordCategory { labReport, prescription, vaccination, visitSummary }

extension RecordCategoryStyle on RecordCategory {
  String get label => switch (this) {
    RecordCategory.labReport    => 'Lab report',
    RecordCategory.prescription => 'Prescription',
    RecordCategory.vaccination  => 'Vaccination',
    RecordCategory.visitSummary => 'Visit summary',
  };

  Color get iconBg => switch (this) {
    RecordCategory.labReport    => const Color(0xFFFEF0E4),
    RecordCategory.prescription => const Color(0xFFEEEDFE),
    RecordCategory.vaccination  => const Color(0xFFE6F5F3),
    RecordCategory.visitSummary => const Color(0xFFE6F1FB),
  };

  Color get iconColor => switch (this) {
    RecordCategory.labReport    => const Color(0xFFF4A261),
    RecordCategory.prescription => const Color(0xFF534AB7),
    RecordCategory.vaccination  => const Color(0xFF1F7F73),
    RecordCategory.visitSummary => const Color(0xFF185FA5),
  };
    IconData get icon => switch (this) {
    RecordCategory.labReport    => Icons.science_outlined,
    RecordCategory.prescription => Icons.medication_outlined,
    RecordCategory.vaccination  => Icons.vaccines_outlined,
    RecordCategory.visitSummary => Icons.medical_information_outlined,
  };
}

class HealthRecord {
  final String id;
  final String title;
  final RecordCategory category;
  final String date;
  final String provider;
  final bool isShared;
  final String notes;      
  final String? fileUrl;   
  final String? ownerId;   

  const HealthRecord({
    required this.id,
    required this.title,
    required this.category,
    required this.date,
    required this.provider,
    this.isShared = false,
    this.notes    = '',   
    this.fileUrl,          
    this.ownerId,         
  });

  String get subtitle => '${category.label} · ${DateFormatter.formatDate(date)} · $provider';
}
