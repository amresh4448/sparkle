import 'package:flutter/material.dart';
import 'package:sparkle/theme/app_colors.dart';
import 'package:sparkle/theme/text_style.dart';
import 'package:sparkle/widgets/app_divider.dart';

class SparkleListItem extends StatelessWidget {
  final Color iconBg;
  final Color iconColor;
  final IconData icon;
  final String title;
  final String subtitle;
  final Widget? badge;
  final bool showDivider;
  final VoidCallback? onTap;

  const SparkleListItem({
    super.key,
    required this.iconBg,
    required this.iconColor,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.badge,
    this.showDivider = true,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: iconBg,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, size: 17, color: iconColor),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: AppTextStyles.bodyBold2.copyWith(
                          fontSize: 14,
                          color: AppColors.secondryGrey,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: AppTextStyles.bodyBold2.copyWith(
                          fontSize: 12,
                          color: AppColors.secondryGrey.withOpacity(0.75),
                        ),
                      ),
                    ],
                  ),
                ),
                if (badge != null) ...[const SizedBox(width: 8), badge!],
              ],
            ),
          ),
        ),
        if (showDivider)
          AppDivider(
            height: 0.5,
            color: AppColors.secondryGrey.withOpacity(0.4),
          ),
      ],
    );
  }
}
