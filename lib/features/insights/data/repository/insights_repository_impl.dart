import 'package:sparkle/features/insights/data/datasource/insights_remote_datasource.dart';
import 'package:sparkle/features/insights/domain/repositories/insights_repository.dart';

class InsightsRepositoryImpl implements InsightsRepository {
  final InsightsRemoteDataSource _dataSource;
  InsightsRepositoryImpl(this._dataSource);

  @override
  Future<Map<String, dynamic>?> fetchProfile(String uid) =>
      _dataSource.fetchProfile(uid);

  @override
  Future<bool> hasRecordOfCategory(String uid, String category) =>
      _dataSource.hasRecordOfCategory(uid, category);

  @override
  Future<DateTime?> fetchLastVisitDate(String uid) =>
      _dataSource.fetchLastVisitDate(uid);

  @override
  Future<List<String>> fetchActivePrescriptions(String uid) =>
      _dataSource.fetchActivePrescriptions(uid);

  @override
  Future<int> fetchDependentsCount(String uid) =>
      _dataSource.fetchDependentsCount(uid);

  @override
  Future<List<String>> fetchDependentsWithNoRecords(String uid) =>
      _dataSource.fetchDependentsWithNoRecords(uid);

  @override
  Future<int> fetchOverdueRemindersCount(String uid) =>
      _dataSource.fetchOverdueRemindersCount(uid);

  @override
  Future<int> fetchTotalRecords(String uid) =>
      _dataSource.fetchTotalRecords(uid);
}
