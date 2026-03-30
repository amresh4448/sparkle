import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sparkle/features/profile/data/models/dependent.dart';
import 'package:sparkle/features/profile/data/repository/profile_repository.dart';

class AddDependentController extends GetxController {
  final ProfileRepository _repository = Get.find<ProfileRepository>();

  final Dependent? existing;
  AddDependentController({this.existing});

  final nameController = TextEditingController();
  final dobController = TextEditingController();
  final bloodGroupController = TextEditingController();
  final allergiesController = TextEditingController();

  final selectedRelation = 'Son'.obs;
  final selectedDob = Rxn<DateTime>();
  final isSaving = false.obs;

  final nameError = RxnString();
  final relationError = RxnString();
  final dobError = RxnString();

  final relations = [
    'Son',
    'Daughter',
    'Father',
    'Mother',
    'Spouse',
    'Sibling',
    'Grandparent',
    'Other',
  ];

  @override
  void onInit() {
    super.onInit();
    if (existing != null) {
      nameController.text = existing!.name;
      selectedRelation.value = existing!.relation;
      bloodGroupController.text = existing!.bloodGroup ?? '';
      allergiesController.text = existing!.allergies ?? '';
      if (existing!.dateOfBirth != null && existing!.dateOfBirth!.isNotEmpty) {
        final dt = DateTime.tryParse(existing!.dateOfBirth!);
        if (dt != null) {
          selectedDob.value = dt;
          dobController.text = _formatDate(dt);
        }
      }
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    dobController.dispose();
    bloodGroupController.dispose();
    allergiesController.dispose();
    super.onClose();
  }

  void selectRelation(String rel) {
    selectedRelation(rel);
    relationError(null);
  }

  void selectDob(DateTime dt) {
    selectedDob(dt);
    dobController.text = _formatDate(dt);
    dobError(null);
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
    return '${dt.day} ${months[dt.month]} ${dt.year}';
  }

  bool _validate() {
    bool valid = true;
    nameError(null);
    dobError(null);

    if (nameController.text.trim().isEmpty) {
      nameError('Name is required');
      valid = false;
    }
    if (selectedDob.value == null) {
      dobError('Date of birth is required');
      valid = false;
    }
    return valid;
  }

  Future<void> save() async {
    if (!_validate()) return;

    try {
      isSaving(true);

      final dependent = Dependent(
        id: existing?.id ?? '',
        name: nameController.text.trim(),
        relation: selectedRelation.value,
        age: _calcAge(selectedDob.value!),
        dateOfBirth: selectedDob.value!.toIso8601String(),
        bloodGroup: bloodGroupController.text.trim(),
        allergies: allergiesController.text.trim(),
      );

      if (existing != null) {
        await _repository.updateDependent(dependent);
      } else {
        await _repository.addDependent(dependent);
      }

      Get.back(result: true);
      Get.snackbar(
        existing != null ? 'Dependent updated' : 'Dependent added',
        '${dependent.name} has been ${existing != null ? 'updated' : 'added'} successfully',
        backgroundColor: const Color(0xFF1F7F73),
        colorText: const Color(0xFFFFFFFF),
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to save. Please try again.',
        backgroundColor: const Color(0xFFE05252),
        colorText: const Color(0xFFFFFFFF),
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
    } finally {
      isSaving(false);
    }
  }

  int _calcAge(DateTime dob) {
    final now = DateTime.now();
    int age = now.year - dob.year;
    if (now.month < dob.month ||
        (now.month == dob.month && now.day < dob.day)) {
      age--;
    }
    return age;
  }
}
