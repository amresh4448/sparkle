import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:sparkle/features/records/data/models/record_model.dart';
import 'package:sparkle/features/reminders/data/models/reminder_model.dart';

class HomeRemoteDataSource {
  final FirebaseFirestore _firestore;
  HomeRemoteDataSource(this._firestore);

  // Profile
  Future<Map<String, dynamic>?> fetchProfile(String uid) async {
    debugPrint('Fetching profile for: $uid');
    final doc = await _firestore.collection('users').doc(uid).get();
    if (!doc.exists || doc.data() == null) return null;
    return doc.data();
  }

  // Upcoming reminders — only non-done, next 7 days, max 3
  Future<List<ReminderModel>> fetchUpcomingReminders(String uid) async {
    debugPrint('Fetching upcoming reminders for: $uid');
    final now = DateTime.now();
    final in7Days = now.add(const Duration(days: 7));

    final snapshot = await _firestore
        .collection('users')
        .doc(uid)
        .collection('reminders')
        .where('isDone', isEqualTo: false)
        .where('dueAt', isGreaterThanOrEqualTo: Timestamp.fromDate(now))
        .where('dueAt', isLessThanOrEqualTo: Timestamp.fromDate(in7Days))
        .orderBy('dueAt')
        .limit(3)
        .get();

    debugPrint('Found ${snapshot.docs.length} upcoming reminders');
    return snapshot.docs
        .map((doc) => ReminderModel.fromFirestore(doc))
        .toList();
  }

  // Recent records — latest 3
  Future<List<RecordModel>> fetchRecentRecords(String uid) async {
    debugPrint(' Fetching recent records for: $uid');
    final snapshot = await _firestore
        .collection('users')
        .doc(uid)
        .collection('records')
        .orderBy('date', descending: true)
        .limit(5)
        .get();

    debugPrint(' Found ${snapshot.docs.length} recent records');
    return snapshot.docs
        .map((doc) => RecordModel.fromJson(doc.id, doc.data()))
        .toList();
  }

  //Dependents count
  Future<int> fetchDependentsCount(String uid) async {
    final snapshot = await _firestore
        .collection('users')
        .doc(uid)
        .collection('dependents')
        .get();
    return snapshot.docs.length;
  }

  //Records count (for insights)
  Future<int> fetchRecordsCount(String uid) async {
    final snapshot = await _firestore
        .collection('users')
        .doc(uid)
        .collection('records')
        .get();
    return snapshot.docs.length;
  }

  //Check vaccination record exists
  Future<bool> hasVaccinationRecord(String uid) async {
    final snapshot = await _firestore
        .collection('users')
        .doc(uid)
        .collection('records')
        .where('category', isEqualTo: 'vaccination')
        .limit(1)
        .get();
    return snapshot.docs.isNotEmpty;
  }
}
