import 'package:sparkle/features/records/data/models/record_model.dart';

abstract class RecordRepository {
  Future<List<RecordModel>> fetchRecords(String userId);
  Future<void> createRecord(String userId, RecordModel record);

}

