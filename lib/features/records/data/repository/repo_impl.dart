import 'package:sparkle/features/records/data/datasource/remote_data_source.dart';
import 'package:sparkle/features/records/data/models/record_model.dart';
import 'package:sparkle/features/records/data/repository/record_repo.dart';

class RecordRepositoryImpl implements RecordRepository {
  final RecordRemoteDataSource recordDataSource;
  RecordRepositoryImpl(this.recordDataSource);

  @override
  Future<List<RecordModel>> fetchRecords(String userId) {
    return recordDataSource.getRecords(userId);
  }

  @override
  Future<void> createRecord(String userId, RecordModel record) {
    return recordDataSource.addRecord(userId, record);
  }





}

