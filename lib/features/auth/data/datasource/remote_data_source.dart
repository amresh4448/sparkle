import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:sparkle/core/services/firebase_service.dart';
import 'package:sparkle/features/auth/data/models/user_model.dart';

class AuthRemoteDataSource {
  final FirebaseFirestore firestore;
  final FirebaseService firebaseService;
  AuthRemoteDataSource(this.firestore, this.firebaseService);

  Future<void> login({required String email, required String password}) async {
    try {
      await firebaseService.auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw Exception(e.message ?? "Login failed");
    }
  }

  Future<void> createAccount({
    required String email,
    required String password,
    required String fullName,
    required DateTime dateOfBirth,
    required String bloodGroup,
    required String allergies,
  }) async {
    try {
      final credential = await firebaseService.auth
          .createUserWithEmailAndPassword(email: email, password: password);

      final userId = credential.user!.uid;

      final user = UserModel(
        id: userId,
        email: email,
        fullName: fullName,
        dateOfBirth: Timestamp.fromDate(dateOfBirth),
        bloodGroup: bloodGroup,
        allergies: allergies,
        createdAt: DateTime.now(),
      );

      await firebaseService.firestore
          .collection('users')
          .doc(userId)
          .set(user.toJson());
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
