
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sparkle/features/records/presentation/controllers/records_controller.dart';
import 'package:sparkle/widgets/cpi.dart';

class SaveButton extends GetView<RecordsController> {
  const SaveButton({super.key});
  @override
  Widget build(BuildContext context) {
    return Obx(() => SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: controller.isLoading.value
            ? null
            : controller.saveRecord,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF1F7F73),
          disabledBackgroundColor: const Color(0xFF1F7F73).withOpacity(0.4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          elevation: 0,
        ),
        child: controller.isLoading.value
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CPI(
                ),
              )
            : const Text(
                'Save record',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
      ),
    ));
  }
}

