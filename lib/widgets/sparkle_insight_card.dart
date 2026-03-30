import 'package:flutter/material.dart';
import 'package:sparkle/theme/app_colors.dart';
import 'package:sparkle/theme/text_style.dart';

class SparkleInsightCard extends StatelessWidget {
  final String label;
  final String title;
  final String actionText;
  final VoidCallback onTap;

  const SparkleInsightCard({
    super.key,
    required this.label,
    required this.title,
    required this.actionText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.primary2.withOpacity(0.1),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.primary2, width: 0.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: AppTextStyles.bodyBold2.copyWith(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.primary2,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              title,
              style: AppTextStyles.bodyBold1.copyWith(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.primary2,
              ),
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                Text(
                  actionText,
                  style: AppTextStyles.bodyBold4.copyWith(
                    color: AppColors.primary2,
                  ),
                ),
                const SizedBox(width: 4),
                Text(
                  '→',
                  style: AppTextStyles.bodyBold1.copyWith(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary2,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
