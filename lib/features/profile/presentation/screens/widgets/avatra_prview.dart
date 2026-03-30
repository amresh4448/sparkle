import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sparkle/features/profile/presentation/controller/add_dependent_controller.dart';
import 'package:sparkle/theme/app_colors.dart';
import 'package:sparkle/theme/text_style.dart';

class AvatarPreview extends GetView<AddDependentController> {
  const AvatarPreview({super.key});

  static final List _colors = [
    (bg: Color(0xFFFEF0E4), text: Color(0xFFC47A3A)),
    (bg: Color(0xFFE6F5F3), text: Color(0xFF1F7F73)),
    (bg: Color(0xFFEEEDFE), text: Color(0xFF534AB7)),
    (bg: Color(0xFFE6F1FB), text: Color(0xFF185FA5)),
  ];

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Obx(() {
        final name = controller.nameController.text;
        final initials = name.trim().isEmpty
            ? '?'
            : name
                  .trim()
                  .split(' ')
                  .map((p) => p.isNotEmpty ? p[0] : '')
                  .take(2)
                  .join()
                  .toUpperCase();
        final colorIdx = name.hashCode.abs() % _colors.length;
        final colors = _colors[colorIdx];

        return Column(
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: colors.bg,
              ),
              child: Center(
                child: Text(
                  initials,
                  style: AppTextStyles.bodyBold1.copyWith(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: colors.text,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              name.trim().isEmpty ? 'New dependent' : name.trim(),
              style: AppTextStyles.bodyBold1.copyWith(
                fontSize: 15,
                color: AppColors.secondryDark,
              ),
            ),
            Text(
              controller.selectedRelation.value,
              style: AppTextStyles.bodyBold2.copyWith(
                fontSize: 12,
                color: AppColors.green.withOpacity(0.8),
              ),
            ),
          ],
        );
      }),
    );
  }
}
