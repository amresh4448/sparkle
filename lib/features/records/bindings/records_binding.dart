import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:sparkle/core/services/firebase_service.dart';
import 'package:sparkle/features/records/data/datasource/remote_data_source.dart';
import 'package:sparkle/features/records/data/repository/record_repo.dart';
import 'package:sparkle/features/records/data/repository/repo_impl.dart';
import 'package:sparkle/features/records/presentation/controllers/records_controller.dart';

class RecordBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<RecordRemoteDataSource>(
      RecordRemoteDataSource(
        FirebaseFirestore.instance,
        Get.find<FirebaseService>(),
      ),
    );
    Get.put<RecordRepository>(
      RecordRepositoryImpl(Get.find<RecordRemoteDataSource>()),
    );
    Get.put<RecordsController>(RecordsController());
  }
}
