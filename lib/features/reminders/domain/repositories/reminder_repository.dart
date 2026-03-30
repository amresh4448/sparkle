import 'package:sparkle/features/reminders/data/models/reminder_model.dart';

abstract class ReminderRepository {
  Future<List<ReminderModel>> fetchReminders(String uid);
  Future<void> addReminder(String uid, ReminderModel reminder);
  Future<void> updateReminder(String uid, ReminderModel reminder);
  Future<void> deleteReminder(String uid, String reminderId);
  Future<void> toggleDone(String uid, String reminderId, bool isDone);
}
