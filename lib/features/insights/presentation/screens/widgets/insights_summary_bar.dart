import 'package:flutter/material.dart';
import 'package:sparkle/theme/app_colors.dart';
import 'package:sparkle/theme/text_style.dart';
import 'package:sparkle/widgets/app_divider.dart';

class InsightsSummaryBar extends StatelessWidget {
  final int insightCount;
  final int recordCount;

  const InsightsSummaryBar({
    super.key,
    required this.insightCount,
    required this.recordCount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.grey20.withOpacity(0.5),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: AppColors.secondryGrey.withOpacity(0.2),
          width: 0.5,
        ),
      ),
      child: Row(
        children: [
        Expanded(
            child: _StatItem(
              value: insightCount.toString(),
              label: 'Active insights',
              color: AppColors.green,
            ),
          ),
          AppDivider(width: 0.5,  color: AppColors.secondryGrey.withOpacity(0.5), isHorizontal: false,),
        Expanded(
            child: _StatItem(
              value: recordCount.toString(),
              label: 'Total records',
              color: const Color(0xFF534AB7),
            ),
          ),
          AppDivider(width: 0.5,color: AppColors.secondryGrey.withOpacity(0.5), isHorizontal: false,),
          Expanded(
            child: _StatItem(
              value: insightCount > 0 ? 'Review' : 'All clear',
              label: 'Status',
              color: insightCount > 0
                  ? const Color(0xFFF4A261)
                  : const Color(0xFF1F7F73),
          ),
          )
        ],
      ),
    );
  }
}




class _StatItem extends StatelessWidget {
  final String value;
  final String label;
  final Color  color;

  const _StatItem({
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: AppTextStyles.bodyBold1.copyWith(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyBold2.copyWith(
              fontSize: 11,
              color: AppColors.secondryGrey,
            ),
          ),
        ],
      ),
    );
  }
}

