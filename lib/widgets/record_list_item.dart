import 'package:flutter/material.dart';
import 'package:sparkle/features/records/data/models/health_recod.dart';
import 'package:sparkle/theme/app_colors.dart';
import 'package:sparkle/theme/text_style.dart';
import 'package:sparkle/widgets/app_divider.dart';
class RecordListItem extends StatelessWidget {
  final HealthRecord record;
  final VoidCallback onTap;
  final bool showDivider;

  const RecordListItem({
    super.key,
    required this.record,
    required this.onTap,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: record.category.iconBg,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.insert_drive_file_outlined,
                    size: 18,
                    color: record.category.iconColor,
                  ),
                ),
                const SizedBox(width: 12),
                // text
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        record.title,
                        style: AppTextStyles.bodyBold1.copyWith(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.secondryGrey,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        record.subtitle,
                        style: AppTextStyles.bodyBold1.copyWith(
                          fontSize: 12,
                          color: AppColors.secondryGrey.withOpacity(0.5),
                        ),
                      ),
                    ],
                  ),
                ),
                // shared badge
                if (record.isShared) ...[
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AppColors.secondryGrey.withOpacity(0.5),
                        width: 0.5,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Shared',
                      style: AppTextStyles.bodyBold1.copyWith(
                        fontSize: 12,
                        color: AppColors.secondryGrey.withOpacity(0.75),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        if (showDivider)
        AppDivider(
          height: 0.5,
          color: AppColors.secondryGrey.withOpacity(0.4),
        )
          
      ],
    );
  }
}