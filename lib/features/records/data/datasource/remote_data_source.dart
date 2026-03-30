
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:sparkle/core/services/firebase_service.dart';
import 'package:sparkle/features/records/data/models/record_model.dart';

class RecordRemoteDataSource {
  final FirebaseFirestore firestore;
  final FirebaseService firebaseService;
  RecordRemoteDataSource(this.firestore, this.firebaseService);

  Future<List<RecordModel>> getRecords(String userId) async {
    final snapshot = await firestore
        .collection('users')
        .doc(userId)
        .collection('records')
        .get();


    return snapshot.docs
        .map((doc) => RecordModel.fromJson(doc.id, doc.data()))
        .toList();
  }

  Future<void> addRecord(String userId, RecordModel record) async {
    await firestore
        .collection('users')
        .doc(userId)
        .collection('records')
        .add(record.toJson());
  }






}