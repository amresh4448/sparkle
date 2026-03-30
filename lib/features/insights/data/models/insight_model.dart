import 'package:flutter/material.dart';

enum InsightType { vaccination, preventive, medication, dependent }

extension InsightTypeStyle on InsightType {
  String get label => switch (this) {
    InsightType.vaccination => 'Sparkle insight · Vaccination',
    InsightType.preventive  => 'Sparkle insight · Preventive care',
    InsightType.medication  => 'Sparkle insight · Medication',
    InsightType.dependent   => 'Sparkle insight · Dependent',
  };

  String get categoryLabel => switch (this) {
    InsightType.vaccination => 'Vaccination',
    InsightType.preventive  => 'Preventive care',
    InsightType.medication  => 'Medication',
    InsightType.dependent   => 'Dependent',
  };

  Color get bgColor => switch (this) {
    InsightType.vaccination => const Color(0xFFEEEDFE),
    InsightType.preventive  => const Color(0xFFFEF0E4),
    InsightType.medication  => const Color(0xFFE6F5F3),
    InsightType.dependent   => const Color(0xFFE6F1FB),
  };

  Color get borderColor => switch (this) {
    InsightType.vaccination => const Color(0xFFAFA9EC),
    InsightType.preventive  => const Color(0xFFF4A261),
    InsightType.medication  => const Color(0xFF5DCAA5),
    InsightType.dependent   => const Color(0xFF85B7EB),
  };

  Color get labelColor => switch (this) {
    InsightType.vaccination => const Color(0xFF3C3489),
    InsightType.preventive  => const Color(0xFFC47A3A),
    InsightType.medication  => const Color(0xFF085041),
    InsightType.dependent   => const Color(0xFF0C447C),
  };

  Color get titleColor => switch (this) {
    InsightType.vaccination => const Color(0xFF26215C),
    InsightType.preventive  => const Color(0xFF7A4010),
    InsightType.medication  => const Color(0xFF04342C),
    InsightType.dependent   => const Color(0xFF042C53),
  };

  Color get descColor => switch (this) {
    InsightType.vaccination => const Color(0xFF534AB7),
    InsightType.preventive  => const Color(0xFFC47A3A),
    InsightType.medication  => const Color(0xFF0F6E56),
    InsightType.dependent   => const Color(0xFF185FA5),
  };

  Color get actionColor => switch (this) {
    InsightType.vaccination => const Color(0xFF534AB7),
    InsightType.preventive  => const Color(0xFFC47A3A),
    InsightType.medication  => const Color(0xFF0F6E56),
    InsightType.dependent   => const Color(0xFF185FA5),
  };

  IconData get icon => switch (this) {
    InsightType.vaccination => Icons.vaccines_outlined,
    InsightType.preventive  => Icons.favorite_border,
    InsightType.medication  => Icons.medication_outlined,
    InsightType.dependent   => Icons.people_outline,
  };
}

class InsightItem {
  final InsightType type;
  final String      title;
  final String      description;
  final String      actionText;
  final VoidCallback  actionRoute;

  const InsightItem({
    required this.type,
    required this.title,
    required this.description,
    required this.actionText,
    required this.actionRoute,
  });
}





class Insight {
  final InsightType  type;
  final String       title;
  final String       actionText;
  final VoidCallback onTap;

  const Insight({
    required this.type,
    required this.title,
    required this.actionText,
    required this.onTap,
  });
}

