
import 'package:get/get.dart';
import 'package:sparkle/core/services/firebase_service.dart';
import 'package:sparkle/features/profile/data/models/dependent.dart';
import 'package:sparkle/features/profile/data/models/user_profile.dart';
import 'package:sparkle/features/profile/data/repository/profile_repository.dart';
import 'package:sparkle/routes/app_routes.dart';

class ProfileController extends GetxController {
  late final FirebaseService _firebaseService;
  late final ProfileRepository _repository;

  final profile = Rxn<UserProfile>();
  final dependents = <Dependent>[].obs;
  final isLoading = true.obs;
  final error = RxnString();

  @override
  void onInit() {
    super.onInit();

    _firebaseService = Get.find();
    _repository = Get.find();

    loadData(); 
  }

  Future<void> loadData() async {
    try {
      isLoading(true);
      error(null);

      final uid = _firebaseService.userId;
      if (uid == null) {
        error('User not logged in');
        return;
      }

      final profileResult = await _repository.getProfile(uid);
      final dependentsResult = await _repository.getDependents();

      profile.value = profileResult;
      dependents.value = dependentsResult;

      print("Profile Name: ${profile.value?.name}");
      print("Dependents: ${dependents.length}");

    } catch (e) {
      print("ERROR: $e");
      error(e.toString());
    } finally {
      isLoading(false);
    }
  }
  
  Future<void> logout() async {
    try {
      await _repository.logout();
      await _firebaseService.auth.signOut();
      Get.offAllNamed(Routes.login);
    } catch (e) {
      Get.snackbar('Error', 'Logout failed: ${e.toString()}');
    }
  }

  int get completionPercent {
    final p = profile.value;
    if (p == null) return 0;
    int filled = 0;
    if (p.name.isNotEmpty)        filled++;
    if (p.dateOfBirth.isNotEmpty) filled++;
    if (p.bloodGroup.isNotEmpty)  filled++;
    if (p.allergies.isNotEmpty)   filled++;
    if (dependents.isNotEmpty)    filled++;
    return ((filled / 5) * 100).round();
  }
}
