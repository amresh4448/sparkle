
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sparkle/features/profile/presentation/screens/sparkle.dart';
import 'package:sparkle/theme/app_colors.dart';
import 'package:sparkle/theme/text_style.dart';

class SettingsCard extends StatelessWidget {
  const SettingsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return SparkleCard(
      child: Column(
        children: [
          _SettingsRow(
            label: 'Privacy & data',
            onTap: () => Get.toNamed('/privacy'),
          ),
          Divider(height: 0.5, thickness: 0.5,
           color: AppColors.secondryDark,
           
           ),
          _SettingsRow(
            label: 'Notification settings',
            onTap: () => Get.toNamed('/notifications'),
            isLast: true,
          ),
        ],
      ),
    );
  }
}

class _SettingsRow extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final bool isLast;

  const _SettingsRow({
    required this.label,
    required this.onTap,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: AppTextStyles.bodyBold1.copyWith(
                fontSize: 14,
           color: AppColors.secondryDark,
              ),
            ),
            Icon(
              Icons.chevron_right,
              size: 18,
           color: AppColors.secondryDark,
            ),
          ],
        ),
      ),
    );
  }
}