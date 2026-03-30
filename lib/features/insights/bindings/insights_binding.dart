import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:sparkle/features/insights/data/datasource/insights_remote_datasource.dart';
import 'package:sparkle/features/insights/data/repository/insights_repository_impl.dart';
import 'package:sparkle/features/insights/domain/repositories/insights_repository.dart';
import 'package:sparkle/features/insights/presentation/controller/insights_controller.dart';

class InsightsBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<InsightsRemoteDataSource>(
      InsightsRemoteDataSource(FirebaseFirestore.instance),
    );
    Get.put<InsightsRepository>(
      InsightsRepositoryImpl(Get.find<InsightsRemoteDataSource>()),
    );
    Get.put<InsightsController>(
      InsightsController(),
    );
  }
}
