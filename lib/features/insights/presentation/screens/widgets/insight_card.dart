import 'package:flutter/material.dart';
import 'package:sparkle/features/insights/data/models/insight_model.dart';
import 'package:sparkle/theme/text_style.dart';

class InsightCard extends StatelessWidget {
  final InsightItem insight;

  const InsightCard({super.key, required this.insight});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => insight.actionRoute(),
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: insight.type.bgColor,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: insight.type.borderColor, width: 0.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  insight.type.icon,
                  size: 14,
                  color: insight.type.labelColor,
                ),
                const SizedBox(width: 5),
                Text(
                  insight.type.label,
                  style: AppTextStyles.bodyBold2.copyWith(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: insight.type.labelColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),

            Text(
              insight.title,
              style: AppTextStyles.bodyBold1.copyWith(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: insight.type.titleColor,
              ),
            ),
            const SizedBox(height: 6),

            Text(
              insight.description,
              style: AppTextStyles.bodyBold2.copyWith(
                fontSize: 12,
                color: insight.type.descColor,
              ),
            ),
            const SizedBox(height: 10),

            Row(
              children: [
                Text(
                  insight.actionText,
                  style: AppTextStyles.bodyBold2.copyWith(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: insight.type.actionColor,
                  ),
                ),
                const SizedBox(width: 4),
                Icon(
                  Icons.arrow_forward,
                  size: 13,
                  color: insight.type.actionColor,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
