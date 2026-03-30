import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:sparkle/features/reminders/data/models/reminder_model.dart';

class ReminderRemoteDataSource {
  final FirebaseFirestore _firestore;

  ReminderRemoteDataSource(this._firestore);

  CollectionReference<Map<String, dynamic>> _col(String uid) =>
      _firestore.collection('users').doc(uid).collection('reminders');

  Future<List<ReminderModel>> fetchReminders(String uid) async {
    final snapshot = await _col(uid).orderBy('dueAt', descending: false).get();
    return snapshot.docs
        .map((doc) => ReminderModel.fromFirestore(doc))
        .toList();
  }

  Future<void> addReminder(String uid, ReminderModel reminder) async {
    debugPrint('Saving reminder to: users/$uid/reminders/');
    await _col(uid).doc(reminder.id).set(reminder.toFirestore());
  }

  Future<void> updateReminder(String uid, ReminderModel reminder) async {
    await _col(uid).doc(reminder.id).update({
      'isDone': reminder.isDone,
      'title': reminder.title,
      'type': reminder.type.name,
      'dueAt': Timestamp.fromDate(reminder.dueAt),
      'notes': reminder.notes,
    });
  }

  Future<void> deleteReminder(String uid, String reminderId) async {
    await _col(uid).doc(reminderId).delete();
  }

  Future<void> toggleDone(String uid, String reminderId, bool isDone) async {
    await _col(uid).doc(reminderId).update({'isDone': isDone});
  }
}
