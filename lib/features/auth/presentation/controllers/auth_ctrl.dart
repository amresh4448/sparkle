import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sparkle/core/utils/loading.dart';
import 'package:sparkle/features/records/data/models/record_model.dart';
import 'package:sparkle/features/auth/data/repository/auth_repo.dart';
import 'package:sparkle/routes/app_routes.dart';

class AuthController extends GetxController {
  final AuthRepository repository;
  AuthController(this.repository);

  var records = <RecordModel>[].obs;
  var isLoading = false.obs;
  var error = ''.obs;
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final fullNameController = TextEditingController();
  final dateOfBirthController = TextEditingController();
  final bloodGroupController = TextEditingController();
  final allergiesController = TextEditingController();

  final loginEmailController = TextEditingController();
  final loginPasswordController = TextEditingController();

  Future<void> createAccount() async {
    LoadingUtils.isLoading(true);
    try {
      await repository.createAccount(
        email: emailController.text,
        password: passwordController.text,
        fullName: fullNameController.text,
        dateOfBirth: dateOfBirthController.text.isNotEmpty
            ? DateTime.tryParse(dateOfBirthController.text) ?? DateTime.now()
            : DateTime.now(),
        bloodGroup: bloodGroupController.text,
        allergies: allergiesController.text,
      );
      Get.snackbar("Success", "Account created successfully");
      Get.offAllNamed(Routes.dashboard);
      isLoading(false);
    } catch (e) {
      log(e.toString());
      Get.snackbar("Error", e.toString());
      isLoading(false);
    } finally {
      isLoading(false);
    }
  }

  Future<void> selectDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );

    if (pickedDate != null) {
      dateOfBirthController.text = DateFormat('dd MMM yyyy').format(pickedDate);
    }
  }

  Future<void> login() async {
    try {
      isLoading.value = true;
      await repository.login(
        email: loginEmailController.text.trim(),
        password: loginPasswordController.text.trim(),
      );

      Get.snackbar("Success", "Login Successful");

      Get.offAllNamed(Routes.dashboard);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
