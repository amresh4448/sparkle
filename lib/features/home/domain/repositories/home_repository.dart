import 'package:sparkle/features/records/data/models/record_model.dart';
import 'package:sparkle/features/reminders/data/models/reminder_model.dart';

abstract class HomeRepository {
  Future<Map<String, dynamic>?> fetchProfile(String uid);
  Future<List<ReminderModel>>   fetchUpcomingReminders(String uid);
  Future<List<RecordModel>>     fetchRecentRecords(String uid);
  Future<int>                   fetchDependentsCount(String uid);
  Future<bool>                  hasVaccinationRecord(String uid);
}
