import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sparkle/core/services/firebase_service.dart';
import 'package:sparkle/features/reminders/data/models/remainder_enum.dart';
import 'package:sparkle/features/reminders/data/models/reminder_model.dart';
import 'package:sparkle/features/reminders/domain/repositories/reminder_repository.dart';

class ReminderController extends GetxController {
  final FirebaseService _firebaseService = Get.find<FirebaseService>();
  final ReminderRepository _repository = Get.find<ReminderRepository>();

  final reminders = <ReminderModel>[].obs;
  final isLoading = false.obs;
  final isSaving = false.obs;
  final error = RxnString();

  final titleController = TextEditingController();
  final notesController = TextEditingController();
  final selectedType = ReminderType.medication.obs;
  final selectedDueAt = DateTime.now().add(const Duration(hours: 1)).obs;
  final titleError = RxnString();

  List<ReminderModel> get upcoming =>
      reminders.where((r) => !r.isDone).toList()
        ..sort((a, b) => a.dueAt.compareTo(b.dueAt));

  List<ReminderModel> get completed =>
      reminders.where((r) => r.isDone).toList();

  @override
  void onInit() {
    super.onInit();
    loadReminders();
  }

  @override
  void onClose() {
    titleController.dispose();
    notesController.dispose();
    super.onClose();
  }

  Future<void> loadReminders() async {
    try {
      isLoading(true);
      error(null);
      final uid = _firebaseService.auth.currentUser?.uid;
      if (uid == null) {
        error('User not logged in');
        return;
      }
      reminders.value = await _repository.fetchReminders(uid);
    } catch (e) {
      error(e.toString());
    } finally {
      isLoading(false);
    }
  }

  Future<void> saveReminder() async {
    if (!_validateForm()) return;
    try {
      isSaving(true);
      final uid = _firebaseService.auth.currentUser?.uid;
      if (uid == null) {
        _showError('User not logged in');
        return;
      }

      final reminder = ReminderModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: titleController.text.trim(),
        type: selectedType.value,
        dueAt: selectedDueAt.value,
        notes: notesController.text.trim(),
        ownerId: uid,
      );
      await _repository.addReminder(uid, reminder);

      await loadReminders();

      _resetForm();

      Get.back();
      Get.snackbar(
        'Reminder added',
        '${reminder.type.label} scheduled for ${formatDueDate(reminder.dueAt)}',
        backgroundColor: const Color(0xFF1F7F73),
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
    } catch (e) {
      _showError('Failed to save reminder. Please try again.');
    } finally {
      isSaving(false);
    }
  }

  Future<void> toggleDone(String reminderId, bool currentDone) async {
    try {
      final uid = _firebaseService.auth.currentUser?.uid;
      if (uid == null) return;
      final index = reminders.indexWhere((r) => r.id == reminderId);
      if (index != -1) {
        reminders[index] = reminders[index].copyWith(isDone: !currentDone);
        reminders.refresh();
      }

      await _repository.toggleDone(uid, reminderId, !currentDone);
    } catch (e) {
      await loadReminders();
      _showError('Failed to update reminder.');
    }
  }

  Future<void> deleteReminder(String reminderId) async {
    try {
      final uid = _firebaseService.auth.currentUser?.uid;
      if (uid == null) return;

      reminders.removeWhere((r) => r.id == reminderId);

      await _repository.deleteReminder(uid, reminderId);
    } catch (e) {
      await loadReminders();
      _showError('Failed to delete reminder.');
    }
  }

  void selectType(ReminderType type) => selectedType(type);
  void selectDueAt(DateTime dateTime) => selectedDueAt(dateTime);

  bool _validateForm() {
    titleError(null);
    if (titleController.text.trim().isEmpty) {
      titleError('Title is required');
      return false;
    }
    return true;
  }

  void _resetForm() {
    titleController.clear();
    notesController.clear();
    selectedType(ReminderType.medication);
    selectedDueAt(DateTime.now().add(const Duration(hours: 1)));
    titleError(null);
  }

  String formatDueDate(DateTime dt) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final due = DateTime(dt.year, dt.month, dt.day);
    final diff = due.difference(today).inDays;

    if (diff == 0) return 'Today, ${_formatTime(dt)}';
    if (diff == 1) return 'Tomorrow, ${_formatTime(dt)}';
    if (diff > 1) return '${_formatDate(dt)}, ${_formatTime(dt)}';
    return 'Overdue · ${_formatDate(dt)}';
  }

  String _formatTime(DateTime dt) {
    final hour = dt.hour % 12 == 0 ? 12 : dt.hour % 12;
    final minute = dt.minute.toString().padLeft(2, '0');
    final period = dt.hour >= 12 ? 'PM' : 'AM';
    return '$hour:$minute $period';
  }

  String _formatDate(DateTime dt) {
    const months = [
      '',
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[dt.month]} ${dt.day}';
  }

  bool get isOverdue => !reminders.any((r) => false); // placeholder

  bool isReminderOverdue(ReminderModel r) =>
      !r.isDone && r.dueAt.isBefore(DateTime.now());

  void _showError(String msg) {
    Get.snackbar(
      'Error',
      msg,
      backgroundColor: const Color(0xFFE05252),
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
    );
  }
}
