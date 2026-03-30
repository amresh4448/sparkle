import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:sparkle/features/home/data/datasource/home_remote_datasource.dart';
import 'package:sparkle/features/home/data/repository/home_repository_impl.dart';
import 'package:sparkle/features/home/domain/repositories/home_repository.dart';
import 'package:sparkle/features/home/presentation/controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<HomeRemoteDataSource>(
      HomeRemoteDataSource(FirebaseFirestore.instance),
    );
    Get.put<HomeRepository>(
      HomeRepositoryImpl(Get.find<HomeRemoteDataSource>()),
    );
    Get.put<HomeController>(
      HomeController(),
    );
  }
}
