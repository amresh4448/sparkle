import 'package:sparkle/features/home/data/datasource/home_remote_datasource.dart';
import 'package:sparkle/features/home/domain/repositories/home_repository.dart';
import 'package:sparkle/features/records/data/models/record_model.dart';
import 'package:sparkle/features/reminders/data/models/reminder_model.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource _dataSource;

  HomeRepositoryImpl(this._dataSource);

  @override
  Future<Map<String, dynamic>?> fetchProfile(String uid) =>
      _dataSource.fetchProfile(uid);

  @override
  Future<List<ReminderModel>> fetchUpcomingReminders(String uid) =>
      _dataSource.fetchUpcomingReminders(uid);

  @override
  Future<List<RecordModel>> fetchRecentRecords(String uid) =>
      _dataSource.fetchRecentRecords(uid);

  @override
  Future<int> fetchDependentsCount(String uid) =>
      _dataSource.fetchDependentsCount(uid);

  @override
  Future<bool> hasVaccinationRecord(String uid) =>
      _dataSource.hasVaccinationRecord(uid);
}
