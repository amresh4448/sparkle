
import 'package:sparkle/features/profile/data/models/dependent.dart';
import 'package:sparkle/features/profile/data/models/user_profile.dart';

abstract class ProfileRepository {

  Future<UserProfile?>  getProfile(String userId);

  Future<List<Dependent>> getDependents();
  Future<void> addDependent(Dependent dependent);
  Future<void> updateProfile(UserProfile profile);
  Future<void> updateDependent(Dependent dependent);
  Future<void> deleteDependent(String id);
  Future<void> logout();


  
}







