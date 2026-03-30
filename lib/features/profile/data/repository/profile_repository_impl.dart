import 'package:sparkle/core/services/firebase_service.dart';
import 'package:sparkle/features/profile/data/data_source/profile_data_source.dart';
import 'package:sparkle/features/profile/data/models/dependent.dart';
import 'package:sparkle/features/profile/data/models/user_profile.dart';
import 'package:sparkle/features/profile/data/repository/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileDataSource _dataSource;
  final FirebaseService _firebaseService;

  ProfileRepositoryImpl(this._dataSource, this._firebaseService);

  @override
  Future<UserProfile?> getProfile(String userId) {
    return _dataSource.getProfile(userId);
  }

  String get _uid => _firebaseService.auth.currentUser?.uid ?? '';

  @override
  Future<void> updateProfile(UserProfile profile) =>  _dataSource.updateProfile(profile);

  @override
  Future<List<Dependent>> getDependents() => _dataSource.getDependents(_uid);

  @override
  Future<void> addDependent(Dependent dependent) =>
      _dataSource.addDependent(_uid, dependent);

  @override
  Future<void> updateDependent(Dependent dependent) =>
      _dataSource.updateDependent(_uid, dependent);

  @override
  Future<void> deleteDependent(String id) =>
      _dataSource.deleteDependent(_uid, id);

  @override
  Future<void> logout() async {
    await _firebaseService.auth.signOut();
      
  }
}
