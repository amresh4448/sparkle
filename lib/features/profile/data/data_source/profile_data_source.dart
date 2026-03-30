import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:sparkle/core/services/firebase_service.dart';
import 'package:sparkle/features/profile/data/models/dependent.dart';
import 'package:sparkle/features/profile/data/models/user_profile.dart';

class ProfileDataSource {
  final FirebaseService _firebaseService;

  ProfileDataSource(this._firebaseService);

  Future<UserProfile?> getProfile(String userId) async {
    final result = await _firebaseService.firestore
        .collection('users')
        .doc(userId)
        .get();
    print("Result ${result.data()}");
    if (!result.exists) return null;
    return UserProfile.fromJson(result.id, result.data()!);
  }

  DocumentReference _userDoc(String uid) =>
      _firebaseService.firestore.collection('users').doc(uid);

  CollectionReference _dependentsCol(String uid) => _firebaseService.firestore
      .collection('users')
      .doc(uid)
      .collection('dependents');

  Future<void> updateProfile(UserProfile profile) async {
    debugPrint('updateProfile: ${profile.id}');
    await _userDoc(profile.id).update({
      'fullName': profile.name,
      'email': profile.email,
      'dateOfBirth': profile.dateOfBirth,
      'bloodGroup': profile.bloodGroup,
      'allergies': profile.allergies,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<List<Dependent>> getDependents(String uid) async {
    debugPrint('getDependents: $uid');
    final snap = await _dependentsCol(
      uid,
    ).orderBy('createdAt', descending: false).get();
    debugPrint('Found ${snap.docs.length} dependents');
    return snap.docs.map((doc) => Dependent.fromFirestore(doc)).toList();
  }

  Future<void> addDependent(String uid, Dependent dependent) async {
    debugPrint('addDependent: ${dependent.name}');
    await _dependentsCol(uid).add(dependent.toFirestore());
    debugPrint('Dependent added');
  }

  Future<void> updateDependent(String uid, Dependent dependent) async {
    debugPrint('updateDependent: ${dependent.id}');
    await _dependentsCol(uid).doc(dependent.id).update({
      'name': dependent.name,
      'relation': dependent.relation,
      'dateOfBirth': dependent.dateOfBirth ?? '',
      'bloodGroup': dependent.bloodGroup ?? '',
      'allergies': dependent.allergies ?? '',
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> deleteDependent(String uid, String depId) async {
    debugPrint('🗑 deleteDependent: $depId');
    await _dependentsCol(uid).doc(depId).delete();
  }
}
