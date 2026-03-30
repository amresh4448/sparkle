import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

class InsightsRemoteDataSource {
  final FirebaseFirestore _firestore;

  InsightsRemoteDataSource(this._firestore);

  CollectionReference<Map<String, dynamic>> _sub(String uid, String sub) =>
      _firestore.collection('users').doc(uid).collection(sub);

  Future<Map<String, dynamic>?> fetchProfile(String uid) async {
    final doc = await _firestore.collection('users').doc(uid).get();
    return doc.data();
  }

  Future<bool> hasRecordOfCategory(String uid, String category) async {
    final snap = await _sub(
      uid,
      'records',
    ).where('category', isEqualTo: category).limit(1).get();
    debugPrint('hasRecordOfCategory($category): ${snap.docs.isNotEmpty}');
    return snap.docs.isNotEmpty;
  }

  Future<DateTime?> fetchLastVisitDate(String uid) async {
    final snap = await _sub(uid, 'records')
        .where('category', isEqualTo: 'visitSummary')
        .orderBy('date', descending: true)
        .limit(1)
        .get();
    if (snap.docs.isEmpty) return null;
    final d = snap.docs.first.data()['date'];
    if (d is String) return DateTime.tryParse(d);
    if (d is Timestamp) return d.toDate();
    return null;
  }

  Future<List<String>> fetchActivePrescriptions(String uid) async {
    final snap = await _sub(uid, 'records')
        .where('category', isEqualTo: 'prescription')
        .orderBy('date', descending: true)
        .limit(3)
        .get();
    return snap.docs
        .map((d) => d.data()['title'] as String? ?? '')
        .where((t) => t.isNotEmpty)
        .toList();
  }

  Future<int> fetchDependentsCount(String uid) async {
    final snap = await _sub(uid, 'dependents').get();
    return snap.docs.length;
  }

  Future<List<String>> fetchDependentsWithNoRecords(String uid) async {
    final depsSnap = await _sub(uid, 'dependents').get();
    final result = <String>[];
    for (final dep in depsSnap.docs) {
      final depData = dep.data();
      final depId = dep.id;
      final recsSnap = await _sub(
        uid,
        'records',
      ).where('dependentId', isEqualTo: depId).limit(1).get();
      if (recsSnap.docs.isEmpty) {
        result.add(depData['name'] as String? ?? 'Dependent');
      }
    }
    return result;
  }

  Future<int> fetchOverdueRemindersCount(String uid) async {
    final snap = await _sub(uid, 'reminders')
        .where('isDone', isEqualTo: false)
        .where('dueAt', isLessThan: Timestamp.fromDate(DateTime.now()))
        .get();
    return snap.docs.length;
  }

  Future<int> fetchTotalRecords(String uid) async {
    final snap = await _sub(uid, 'records').get();
    return snap.docs.length;
  }
}
