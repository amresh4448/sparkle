
import 'package:flutter/material.dart';
import 'package:sparkle/features/records/data/models/health_recod.dart';
import 'package:sparkle/theme/app_colors.dart';
import 'package:sparkle/theme/text_style.dart';
import 'package:sparkle/widgets/record_list_item.dart';

class RecordListCard extends StatelessWidget {
  final List<HealthRecord> records;
  final String? hint; 
  const RecordListCard({
    super.key,
    required this.records,
    this.hint = 'Tap any record to view or edit',
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: AppColors.secondryWhite.withOpacity(0.07),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: AppColors.secondryGrey,
              width: 0.5,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 14, vertical: 4),
            child: ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: records.length,
              itemBuilder: (context, index) {
                return RecordListItem(
                  record: records[index],
                  showDivider: index < records.length - 1,
                  onTap: () {
                  },
                );
              },
            ),
          ),
        ),
        if (hint != null) ...[
          const SizedBox(height: 10),
          Text(
            hint!,
            style: AppTextStyles.bodyBold1.copyWith(
              fontSize: 12,
              color: AppColors.secondryBlack.withOpacity(0.5),
            ),
          ),
        ],
      ],
    );
  }
}

