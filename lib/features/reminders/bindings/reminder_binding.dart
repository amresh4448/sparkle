import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:sparkle/features/reminders/data/datasource/reminder_remote_datasource.dart';
import 'package:sparkle/features/reminders/data/repository/reminder_repository_impl.dart';
import 'package:sparkle/features/reminders/domain/repositories/reminder_repository.dart';
import 'package:sparkle/features/reminders/presentation/controller/reminder_controller.dart';

class ReminderBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<ReminderRemoteDataSource>(
      ReminderRemoteDataSource(FirebaseFirestore.instance),
    );
    Get.put<ReminderRepository>(
      ReminderRepositoryImpl(Get.find<ReminderRemoteDataSource>()),
    );
    Get.put<ReminderController>(
      ReminderController(),
    );
  }
}
