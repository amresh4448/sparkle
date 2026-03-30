import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sparkle/features/profile/presentation/controller/profile_controller.dart';
import 'package:sparkle/theme/app_colors.dart';
import 'package:sparkle/theme/text_style.dart';

class ProfileAppBar extends GetView<ProfileController> {
  const ProfileAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 120,
      pinned: true,
      backgroundColor: AppColors.succesGreen,

      flexibleSpace: FlexibleSpaceBar(
        background: Obx(() {
          final p = controller.profile.value;
          if (p == null) return const SizedBox();
          return Container(
            color: AppColors.succesGreen,

            padding: const EdgeInsets.fromLTRB(16, 40, 16, 16),
            child: Row(
              children: [
                // avatar circle
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.2),
                  ),
                  child: Center(
                    child: Text(
                      p.name.split(' ').map((e) => e[0]).take(2).join().toUpperCase(),
                      style: AppTextStyles.heading3.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
p.name.isNotEmpty
    ? p.name[0].toUpperCase() + p.name.substring(1).toLowerCase()
    : '' ,                     style: AppTextStyles.bodyBold1.copyWith(
                        color: AppColors.white,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      p.email,
                      style: AppTextStyles.bodyBold2.copyWith(
                        fontSize: 14,
                        color: AppColors.secondryWhite,
                      ),
                    ),
                    const SizedBox(height: 6),
                    // completion bar
                    Obx(
                      () => Row(
                        children: [
                          SizedBox(
                            width: 120,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(3),
                              child: LinearProgressIndicator(
                                value: controller.completionPercent / 50,
                                minHeight: 4,
                                backgroundColor: Colors.white.withOpacity(0.2),
                                valueColor: const AlwaysStoppedAnimation(
                                  Colors.white,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '${controller.completionPercent}%',
                            style: AppTextStyles.bodyBold2.copyWith(
                              fontSize: 11,
                              color: AppColors.secondryWhite,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
