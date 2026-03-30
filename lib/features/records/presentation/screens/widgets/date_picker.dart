import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sparkle/features/profile/presentation/screens/sparkle.dart';
import 'package:sparkle/features/records/presentation/controllers/records_controller.dart';
import 'package:sparkle/theme/app_colors.dart';
import 'package:sparkle/theme/text_style.dart';

class DatePickerCard extends GetView<RecordsController> {
  const DatePickerCard({super.key});

  @override
  Widget build(BuildContext context) {
    return SparkleCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Date',
            style: AppTextStyles.bodyBold1.copyWith(
              fontSize: 14,
              color: AppColors.secondryBlack,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 10),
          Obx(
            () => GestureDetector(
              onTap: () => _pickDate(context),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 13,
                ),
                decoration: BoxDecoration(
                  color: AppColors.grey20,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.calendar_today_outlined,
                      size: 16,
                      color: Color(0xFF1F7F73),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      controller.formatDate(controller.selectedDate.value),
                      style: AppTextStyles.bodyBold1.copyWith(
                        fontSize: 14,
                        color: AppColors.secondryBlack,
                      ),
                    ),
                    const Spacer(),
                    Icon(
                      Icons.chevron_right,
                      size: 16,
                      color: AppColors.secondryBlack,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _pickDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: controller.selectedDate.value,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      builder: (ctx, child) => Theme(
        data: ThemeData.dark().copyWith(
          colorScheme: const ColorScheme.dark(
            primary: Color(0xFF1F7F73),
            surface: Color(0xFF1E2A29),
          ),
          dialogBackgroundColor: const Color(0xFF1E2A29),
        ),
        child: child!,
      ),
    );
    if (picked != null) controller.selectDate(picked);
  }
}
