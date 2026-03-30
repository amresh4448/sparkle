import 'package:flutter/material.dart';

enum ReminderType { medication, appointment, followUp }

extension ReminderTypeStyle on ReminderType {
  String get label => switch (this) {
    ReminderType.medication => 'Medication',
    ReminderType.appointment => 'Appointment',
    ReminderType.followUp => 'Follow-up',
  };

  Color get iconBg => switch (this) {
    ReminderType.medication => const Color(0xFFE6F5F3),
    ReminderType.appointment => const Color(0xFFFEF0E4),
    ReminderType.followUp => const Color(0xFFEEEDFE),
  };

  Color get iconColor => switch (this) {
    ReminderType.medication => const Color(0xFF1F7F73),
    ReminderType.appointment => const Color(0xFFF4A261),
    ReminderType.followUp => const Color(0xFF534AB7),
  };

  IconData get icon => switch (this) {
    ReminderType.medication => Icons.medication_outlined,
    ReminderType.appointment => Icons.calendar_today_outlined,
    ReminderType.followUp => Icons.replay_outlined,
  };
}