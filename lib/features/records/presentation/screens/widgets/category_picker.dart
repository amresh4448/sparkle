
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';
import 'package:sparkle/features/profile/presentation/screens/sparkle.dart';
import 'package:sparkle/features/records/data/models/health_recod.dart';
import 'package:sparkle/features/records/presentation/controllers/records_controller.dart';
import 'package:sparkle/theme/app_colors.dart';
import 'package:sparkle/theme/text_style.dart';

class CategoryPickerCard extends GetView<RecordsController> {
  const CategoryPickerCard({super.key});


  @override
  Widget build(BuildContext context) {
    return SparkleCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Category',
            style: AppTextStyles.bodyBold1.copyWith(
              fontSize: 14,
              color: AppColors.secondryBlack,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 12),
          Obx(() => Row(
            children: RecordCategory.values.map((cat) {
              final isSelected = controller.selectedCategory.value == cat;
              return Expanded(
                child: GestureDetector(
                  onTap: () => controller.selectCategory(cat),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    margin: const EdgeInsets.only(right: 8),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? cat.iconBg
                          : Colors.white.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSelected
                            ? cat.iconColor.withOpacity(0.4)
                            : AppColors.secondryBlack.withOpacity(0.5),
                        width: 0.5,
                      ),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          cat.icon,
                          size: 20,
                          color: isSelected
                              ? cat.iconColor
                              : AppColors.secondryBlack,
                        ),
                        const SizedBox(height: 5),
                        Text(
                          cat.label,
                          textAlign: TextAlign.center,
            style: AppTextStyles.bodyBold1.copyWith(
                            fontSize: 10,
                            // fontWeight: FontWeight.w500,
                            color: isSelected
                                ? cat.iconColor
                                : AppColors.secondryBlack.withOpacity(0.5),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          )),
        ],
      ),
    );
  }
}