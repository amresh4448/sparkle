import 'package:get/get.dart';
import 'package:sparkle/core/services/firebase_service.dart';
import 'package:sparkle/features/profile/data/data_source/profile_data_source.dart';
import 'package:sparkle/features/profile/data/repository/profile_repository.dart';
import 'package:sparkle/features/profile/data/repository/profile_repository_impl.dart';
import 'package:sparkle/features/profile/presentation/controller/profile_controller.dart';

class ProfileBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<FirebaseService>()) {
      Get.lazyPut<FirebaseService>(() => FirebaseService());
    }

    Get.lazyPut<ProfileDataSource>(
      () => ProfileDataSource(Get.find<FirebaseService>()),
    );

    Get.lazyPut<ProfileRepository>(
      () => ProfileRepositoryImpl(
        Get.find<ProfileDataSource>(),
        Get.find<FirebaseService>(),
      ),
    );

    Get.lazyPut<ProfileController>(() => ProfileController());
  }
}
