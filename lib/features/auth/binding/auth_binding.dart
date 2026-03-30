import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:sparkle/core/services/firebase_service.dart';
import 'package:sparkle/features/auth/data/datasource/remote_data_source.dart';
import 'package:sparkle/features/auth/data/repository/auth_repo.dart';
import 'package:sparkle/features/auth/data/repository/repo_impl.dart';
import 'package:sparkle/features/auth/presentation/controllers/auth_ctrl.dart';

class RecordBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => FirebaseFirestore.instance);
    Get.lazyPut(() => AuthRemoteDataSource(Get.find(), Get.find()));
    Get.lazyPut<AuthRepository>(() => AuthRepositoryImpl(Get.find()));
    Get.lazyPut(() => AuthController(Get.find()));
    Get.lazyPut(() => FirebaseService());
  }
}
