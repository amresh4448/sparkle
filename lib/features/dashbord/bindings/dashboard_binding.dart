import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:sparkle/core/services/firebase_service.dart';
import 'package:sparkle/features/dashbord/data/dashboard_repository.dart';
import 'package:sparkle/features/dashbord/presentation/controllers/bottom_nav_controller.dart';
import 'package:sparkle/features/home/bindings/home_binding.dart';
import 'package:sparkle/features/insights/bindings/insights_binding.dart';
import 'package:sparkle/features/profile/data/data_source/profile_data_source.dart';
import 'package:sparkle/features/profile/data/repository/profile_repository.dart';
import 'package:sparkle/features/profile/data/repository/profile_repository_impl.dart';
import 'package:sparkle/features/profile/presentation/controller/profile_controller.dart';
import 'package:sparkle/features/records/data/datasource/remote_data_source.dart';
import 'package:sparkle/features/records/data/repository/record_repo.dart';
import 'package:sparkle/features/records/data/repository/repo_impl.dart';
import 'package:sparkle/features/records/presentation/controllers/records_controller.dart';
import 'package:sparkle/features/reminders/data/datasource/reminder_remote_datasource.dart';
import 'package:sparkle/features/reminders/data/repository/reminder_repository_impl.dart';
import 'package:sparkle/features/reminders/domain/repositories/reminder_repository.dart';
import 'package:sparkle/features/reminders/presentation/controller/reminder_controller.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BottomNavController());
    Get.lazyPut(() => DashboardRepository());
    Get.lazyPut<FirebaseService>(() => FirebaseService());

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

    Get.put<ReminderRemoteDataSource>(
      ReminderRemoteDataSource(FirebaseFirestore.instance),
    );
    Get.put<ReminderRepository>(
      ReminderRepositoryImpl(Get.find<ReminderRemoteDataSource>()),
    );
    Get.put<ReminderController>(ReminderController());
    
    HomeBinding().dependencies();
    InsightsBinding().dependencies();
  }
}
