import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sparkle/features/profile/presentation/screens/sparkle.dart';
import 'package:sparkle/features/records/presentation/controllers/records_controller.dart';
import 'package:sparkle/theme/app_colors.dart';
import 'package:sparkle/theme/text_style.dart';

class ShareToggleCard extends GetView<RecordsController> {
  const ShareToggleCard({super.key});


  @override
  Widget build(BuildContext context) {
    return SparkleCard(
      child: Obx(() => Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: controller.isShared.value
                  ? const Color(0xFF1F7F73).withOpacity(0.15)
                  : AppColors.grey20,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              Icons.share_outlined,
              size: 18,
              color: controller.isShared.value
                  ? const Color(0xFF1F7F73)
                  : AppColors.secondryBlack.withOpacity(0.5),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                 Text(
                  'Share with caregiver',
                  style: AppTextStyles.bodyBold1.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.secondryBlack,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Mark this record as shareable',
                  style: AppTextStyles.bodyBold1.copyWith(
                    fontSize: 11,
                    color: AppColors.secondryBlack.withOpacity(0.7),
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: controller.isShared.value,
            onChanged: controller.toggleShared,
            activeColor: const Color(0xFF1F7F73),
            activeTrackColor: const Color(0xFF1F7F73).withOpacity(0.3),
            inactiveThumbColor: AppColors.secondryBlack.withOpacity(0.5),
            inactiveTrackColor: AppColors.grey20
          ),
        ],
      )),
    );
  }
}