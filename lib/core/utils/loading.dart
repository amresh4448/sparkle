import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sparkle/widgets/cpi.dart';

class LoadingUtils {
  static final RxBool isLoading = false.obs;

  static void showLoading() {
    Get.dialog(const Center(child: CPI()), barrierDismissible: false);
  }

  static void hideLoading() {
    if (Get.isDialogOpen ?? false) {
      Get.back();
    }
  }
}
