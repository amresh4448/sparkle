import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:sparkle/core/services/firebase_service.dart';
import 'package:sparkle/features/insights/data/models/insight_model.dart';
import 'package:sparkle/features/insights/domain/repositories/insights_repository.dart';
import 'package:sparkle/routes/app_routes.dart';

class InsightsController extends GetxController {
  final FirebaseService _firebaseService = Get.find<FirebaseService>();
  final InsightsRepository _repository = Get.find<InsightsRepository>();

  final insights = <InsightItem>[].obs;
  final isLoading = true.obs;
  final error = RxnString();

  final totalInsights = 0.obs;
  final activeInsights = 0.obs;
  final totalRecords = 0.obs;

  @override
  void onInit() {
    super.onInit();
    loadInsights();
  }

  Future<void> loadInsights() async {
    try {
      isLoading(true);
      error(null);

      final uid = _firebaseService.auth.currentUser?.uid;
      if (uid == null) {
        error('User not logged in');
        return;
      }

      debugPrint(' Generating insights for: $uid');

      final results = await Future.wait([
        _repository.hasRecordOfCategory(uid, 'vaccination'),
        _repository.fetchLastVisitDate(uid),
        _repository.fetchActivePrescriptions(uid),
        _repository.fetchDependentsWithNoRecords(uid),
        _repository.fetchOverdueRemindersCount(uid),
        _repository.fetchProfile(uid),
        _repository.fetchTotalRecords(uid),
      ]);

      final hasVaccination = results[0] as bool;
      final lastVisit = results[1] as DateTime?;
      final prescriptions = results[2] as List<String>;
      final depsWithNoRecords = results[3] as List<String>;
      final overdueCount = results[4] as int;
      final profile = results[5] as Map<String, dynamic>?;
      final recCount = results[6] as int;

      totalRecords(recCount);

      final generated = <InsightItem>[];

      if (!hasVaccination) {
        generated.add(
           InsightItem(
            type: InsightType.vaccination,
            title: 'No vaccination record on file',
            description:
                'Consider uploading your vaccination history so we can check your coverage.',
            actionText: 'Upload vaccination record',
            actionRoute: ()=> Get.toNamed(Routes.addRecord),

          ),
        );
      }

      final checkupOverdue =
          lastVisit == null ||
          DateTime.now().difference(lastVisit).inDays > 365;
      if (checkupOverdue) {
        generated.add(
          InsightItem(
            type: InsightType.preventive,
            title: 'Annual checkup may be due',
            description: lastVisit == null
                ? 'No visit summary found. Consider scheduling a routine checkup.'
                : 'Your last visit was over 12 months ago. Time for a checkup.',
            actionText: 'Add visit summary',
            actionRoute: (){Get.toNamed(Routes.addRecord);}
          ),
        );
      }

      if (prescriptions.isNotEmpty) {
        final names = prescriptions.take(2).join(', ');
        generated.add(
          InsightItem(
            type: InsightType.medication,
            title:
                'Active prescription${prescriptions.length > 1 ? 's' : ''} on file',
            description:
                'You have $names on record. Set reminders to stay on track.',
            actionText: 'View records',
            actionRoute: (){Get.toNamed(Routes.records);}
          ),
        );
      }

      for (final depName in depsWithNoRecords) {
        generated.add(
          InsightItem(
            type: InsightType.dependent,
            title: 'No records added for $depName',
            description:
                'Add health records for $depName to get personalised insights for them too.',
            actionText: 'Add record for $depName',
            actionRoute: (){Get.toNamed(Routes.records);}
          ),
        );
      }

      if (overdueCount > 0) {
        generated.add(
          InsightItem(
            type: InsightType.medication,
            title:
                '$overdueCount reminder${overdueCount > 1 ? 's' : ''} overdue',
            description:
                'You have $overdueCount overdue reminder${overdueCount > 1 ? 's' : ''}. Mark them done or reschedule.',
            actionText: 'View reminders',
            actionRoute: ()=> Get.toNamed(Routes.reminders),
          ),
        );
      }

      if (profile != null) {
        final missingFields = <String>[];
        if ((profile['bloodGroup'] ?? '').toString().isEmpty) {
          missingFields.add('blood group');
        }
        if ((profile['dateOfBirth'] ?? '').toString().isEmpty) {
          missingFields.add('date of birth');
        }
        if ((profile['allergies'] ?? '').toString().isEmpty) {
          missingFields.add('allergies');
        }
        if (missingFields.isNotEmpty) {
          generated.add(
            InsightItem(
              type: InsightType.preventive,
              title: 'Your health profile is incomplete',
              description:
                  'Missing: ${missingFields.join(', ')}. Complete your profile for better insights.',
              actionText: 'Complete profile',
              actionRoute: ()=> Get.toNamed(Routes.profile)
            ),
          );
        }
      }

      if (recCount == 0) {
        generated.add(
           InsightItem(
            type: InsightType.preventive,
            title: 'Your health vault is empty',
            description:
                'Start by uploading a prescription, lab report, or vaccination record.',
            actionText: 'Add your first record',
            actionRoute: ()=> Get.toNamed(Routes.addRecord),
          ),
        );
      }

      insights.value = generated;
      totalInsights(generated.length);
      activeInsights(generated.length);
      debugPrint('Generated ${generated.length} insights');
    } catch (e) {
      error(e.toString());
      debugPrint('Insights error: $e');
    } finally {
      isLoading(false);
    }
  }
}
