import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sparkle/core/utils/date_formatter.dart';
import 'package:sparkle/features/profile/presentation/controller/profile_controller.dart';
import 'package:sparkle/features/profile/presentation/screens/sparkle.dart';
import 'package:sparkle/theme/app_colors.dart';
import 'package:sparkle/theme/text_style.dart';

class MyDetailsCard extends GetView<ProfileController> {
  const MyDetailsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final p = controller.profile.value;
      if (p == null) return const SizedBox();
      return SparkleCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'My details',
              style: AppTextStyles.bodyBold2.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.secondryDark,
              ),
            ),
            const SizedBox(height: 12),
            _DetailRow(label: 'Date of birth', value: DateFormatter.formatDate(p.dateOfBirth)),
            _DetailRow(label: 'Blood group', value: p.bloodGroup),
            _DetailRow(label: 'Allergies', value: p.allergies, isLast: true),
          ],
        ),
      );
    });
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isLast;

  const _DetailRow({
    required this.label,
    required this.value,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 11),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: AppTextStyles.bodyBold2.copyWith(
                  color: AppColors.secondryDark,
                  fontSize: 14,
                ),
              ),
              Text(
                value,
                style: AppTextStyles.bodyBold2.copyWith(
                  color: AppColors.secondryDark,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
        if (!isLast)
          Divider(height: 0.5, thickness: 0.5, color: AppColors.secondryDark.withOpacity(0.5)),
      ],
    );
  }
}
