import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sparkle/features/profile/data/models/dependent.dart';
import 'package:sparkle/features/profile/presentation/controller/profile_controller.dart';
import 'package:sparkle/features/profile/presentation/screens/sparkle.dart';
import 'package:sparkle/routes/app_routes.dart';
import 'package:sparkle/theme/app_colors.dart';
import 'package:sparkle/theme/text_style.dart';
import 'package:sparkle/widgets/app_divider.dart';

class DependentsCard extends GetView<ProfileController> {
  const DependentsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => SparkleCard(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Dependents',
                  style: AppTextStyles.bodyBold1.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.secondryDark,
                  ),
                ),
                GestureDetector(
                  onTap: () => Get.toNamed(Routes.addDependent),
                  child:  Text(
                    '+ Add',
                    style: AppTextStyles.bodyBold2.copyWith(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1F7F73),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (controller.dependents.isEmpty)
              _EmptyDependents()
            else
              ...controller.dependents.asMap().entries.map((e) {
                return _DependentRow(
                  dependent: e.value,
                  isLast: e.key == controller.dependents.length - 1,
                );
              }),
          ],
        ),
      ),
    );
  }
}

class _DependentRow extends StatelessWidget {
  final Dependent dependent;
  final bool isLast;

  const _DependentRow({required this.dependent, this.isLast = false});

  static const _avatarColors = [
    (bg: Color(0xFFFEF0E4), text: Color(0xFFC47A3A)),
    (bg: Color(0xFFE6F5F3), text: Color(0xFF1F7F73)),
    (bg: Color(0xFFEEEDFE), text: Color(0xFF534AB7)),
    (bg: Color(0xFFE6F1FB), text: Color(0xFF185FA5)),
  ];

  @override
  Widget build(BuildContext context) {
    final colorIdx = dependent.id.hashCode % _avatarColors.length;
    final colors = _avatarColors[colorIdx.abs()];

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: colors.bg,
                ),
                child: Center(
                  child: Text(
                    dependent.initials,
                    style: AppTextStyles.bodyBold2.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: colors.text,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      dependent.name,
                      style: AppTextStyles.bodyBold1.copyWith(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.secondryDark,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      dependent.subtitle,
                      style: AppTextStyles.bodyBold2.copyWith(
                        fontSize: 12,
                        color: AppColors.secondryGrey,
                      ),
                    ),
                  ],
                ),
              ),
              // record badge
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.secondryDark, width: 0.5),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${dependent.recordCount} records',
                  style: AppTextStyles.bodyBold2.copyWith(
                    fontSize: 11,
                    color: AppColors.secondryDark,
                  ),
                ),
              ),
            ],
          ),
        ),
        if (!isLast)
          AppDivider(height: 0.5, color: AppColors.secondryDark.withOpacity(0.5)),
      ],
    );
  }
}

class _EmptyDependents extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Center(
        child: Text(
          'No dependents added yet',
          style: AppTextStyles.bodyBold1.copyWith(
            fontSize: 13,
            color: AppColors.secondryGrey,
          ),
        ),
      ),
    );
  }
}
