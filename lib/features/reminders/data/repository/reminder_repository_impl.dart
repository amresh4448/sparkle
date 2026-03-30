import 'package:sparkle/features/reminders/data/datasource/reminder_remote_datasource.dart';
import 'package:sparkle/features/reminders/data/models/reminder_model.dart';
import 'package:sparkle/features/reminders/domain/repositories/reminder_repository.dart';

class ReminderRepositoryImpl implements ReminderRepository {
  final ReminderRemoteDataSource _dataSource;

  ReminderRepositoryImpl(this._dataSource);

  @override
  Future<List<ReminderModel>> fetchReminders(String uid) =>
      _dataSource.fetchReminders(uid);

  @override
  Future<void> addReminder(String uid, ReminderModel reminder) =>
      _dataSource.addReminder(uid, reminder);

  @override
  Future<void> updateReminder(String uid, ReminderModel reminder) =>
      _dataSource.updateReminder(uid, reminder);

  @override
  Future<void> deleteReminder(String uid, String reminderId) =>
      _dataSource.deleteReminder(uid, reminderId);

  @override
  Future<void> toggleDone(String uid, String reminderId, bool isDone) =>
      _dataSource.toggleDone(uid, reminderId, isDone);
}
