import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:sparkle/core/services/firebase_service.dart';
import 'package:sparkle/features/home/domain/repositories/home_repository.dart';
import 'package:sparkle/features/insights/data/models/insight_model.dart';
import 'package:sparkle/features/records/data/models/record_model.dart';
import 'package:sparkle/features/reminders/data/models/reminder_model.dart';

class HomeController extends GetxController {

  final FirebaseService _firebaseService = Get.find<FirebaseService>();
  final HomeRepository  _repository      = Get.find<HomeRepository>();

  // Profile state 
  final userName          = ''.obs;
  final userInitials      = ''.obs;
  final profilePercent    = 0.obs;
  final profileActionLabel = 'Complete profile'.obs;

  // Dashboard data 
  final upcomingReminders = <ReminderModel>[].obs;
  final recentRecords     = <RecordModel>[].obs;
  final insights          = <Insight>[].obs;

  // Loading states 
  final isLoadingProfile   = true.obs;
  final isLoadingReminders = true.obs;
  final isLoadingRecords   = true.obs;
  final isLoadingInsights  = true.obs;

  // Error state
  final error = RxnString();

  @override
  void onInit() {
    super.onInit();
    loadDashboard();
  }

  // Load everything in parallel 
  Future<void> loadDashboard() async {
    final uid = _firebaseService.auth.currentUser?.uid;
    if (uid == null) {
      error('User not logged in');
      return;
    }
    debugPrint(' Loading dashboard for: $uid');

    // run all fetches in parallel — faster than sequential
    await Future.wait([
      _loadProfile(uid),
      _loadReminders(uid),
      _loadRecords(uid),
      _loadInsights(uid),
    ]);
  }

  // Profile 
  Future<void> _loadProfile(String uid) async {
    try {
      isLoadingProfile(true);
      final data = await _repository.fetchProfile(uid);
      if (data == null) return;

      final name = data['fullName'] as String? ?? '';
      userName(name);
      userInitials(_buildInitials(name));

      // compute completion %
      _computeProfileCompletion(data);
    } catch (e) {
      debugPrint(' Profile load error: $e');
    } finally {
      isLoadingProfile(false);
    }
  }

  void _computeProfileCompletion(Map<String, dynamic> data) {
    int filled = 0;
    final checks = [
      data['fullName'],
      data['dateOfBirth'],
      data['bloodGroup'],
      data['allergies'],
      data['email'],
    ];
    for (final v in checks) {
      if (v != null && v.toString().isNotEmpty) filled++;
    }
    final percent = ((filled / checks.length) * 100).round();
    profilePercent(percent);

    // set action label based on what's missing
    if (data['bloodGroup'] == null || data['bloodGroup'].toString().isEmpty) {
      profileActionLabel('Add blood group');
    } else if (data['dateOfBirth'] == null || data['dateOfBirth'].toString().isEmpty) {
      profileActionLabel('Add date of birth');
    } else if (data['allergies'] == null || data['allergies'].toString().isEmpty) {
      profileActionLabel('Add allergies');
    } else {
      profileActionLabel('View profile');
    }
  }

  String _buildInitials(String name) {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    if (parts.isNotEmpty && parts[0].isNotEmpty) {
      return parts[0][0].toUpperCase();
    }
    return '?';
  }

  //  Reminders 
  Future<void> _loadReminders(String uid) async {
    try {
      isLoadingReminders(true);
      upcomingReminders.value = await _repository.fetchUpcomingReminders(uid);
      debugPrint(' Loaded ${upcomingReminders.length} upcoming reminders');
    } catch (e) {
      debugPrint(' Reminders load error: $e');
    } finally {
      isLoadingReminders(false);
    }
  }

  // ── Records 
  Future<void> _loadRecords(String uid) async {
    try {
      isLoadingRecords(true);
      recentRecords.value = await _repository.fetchRecentRecords(uid);
      debugPrint('Loaded ${recentRecords.length} recent records');
    } catch (e) {
      debugPrint(' Records load error: $e');
    } finally {
      isLoadingRecords(false);
    }
  }

  // Insights engine (rule-based) 
  Future<void> _loadInsights(String uid) async {
    try {
      isLoadingInsights(true);
      final hasVaccination = await _repository.hasVaccinationRecord(uid);
      final dependentsCount = await _repository.fetchDependentsCount(uid);

      final generated = <Insight>[];

      // Rule 1 — no vaccination record
      if (!hasVaccination) {
        generated.add(Insight(
          type:       InsightType.vaccination,
          title:      'No vaccination record on file',
          actionText: 'Upload your vaccination history',
          onTap:      () => Get.toNamed('/records/add'),
        ));
      }

      // Rule 2 — profile incomplete
      if (profilePercent.value < 80) {
        generated.add(Insight(
          type:       InsightType.preventive,
          title:      'Complete your health profile',
          actionText: 'Add missing health details',
          onTap:      () => Get.toNamed('/profile'),
        ));
      }

      // Rule 3 — no dependents added
      if (dependentsCount == 0) {
        generated.add(Insight(
          type:       InsightType.dependent,
          title:      'No dependents added yet',
          actionText: 'Add a family member',
          onTap:      () => Get.toNamed('/add-dependent'),
        ));
      }

      // Rule 4 — upcoming reminders overdue
      final overdueCount = upcomingReminders
          .where((r) => r.dueAt.isBefore(DateTime.now()))
          .length;
      if (overdueCount > 0) {
        generated.add(Insight(
          type:       InsightType.medication,
          title:      '$overdueCount reminder${overdueCount > 1 ? 's' : ''} overdue',
          actionText: 'View reminders',
          onTap:      () => Get.toNamed('/reminders'),
        ));
      }

      insights.value = generated;
      debugPrint('Generated ${insights.length} insights');
    } catch (e) {
      debugPrint('Insights load error: $e');
    } finally {
      isLoadingInsights(false);
    }
  }

  // Reminder badge label 
  String reminderBadgeLabel(ReminderModel reminder) {
    final now   = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final due   = DateTime(
        reminder.dueAt.year, reminder.dueAt.month, reminder.dueAt.day);
    final diff  = due.difference(today).inDays;

    if (diff == 0) return 'Today';
    if (diff == 1) return 'Tomorrow';
    if (diff  > 1) return '$diff days';
    return 'Overdue';
  }

  // Reminder subtitle 
  String reminderSubtitle(ReminderModel reminder) {
    final dt = reminder.dueAt;
    final now   = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final due   = DateTime(dt.year, dt.month, dt.day);
    final diff  = due.difference(today).inDays;

    final time = _formatTime(dt);
    if (diff == 0) return 'Today, $time';
    if (diff == 1) return 'Tomorrow, $time';

    const months = [
      '', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${months[dt.month]} ${dt.day}, $time';
  }

  String _formatTime(DateTime dt) {
    final hour   = dt.hour % 12 == 0 ? 12 : dt.hour % 12;
    final minute = dt.minute.toString().padLeft(2, '0');
    final period = dt.hour >= 12 ? 'PM' : 'AM';
    return '$hour:$minute $period';
  }

  // Record subtitle 
  String recordSubtitle(RecordModel record) {
    const months = [
      '', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    final d = record.date;
    return '${months[d.month]} ${d.day} · ${record.provider}';
  }
}
