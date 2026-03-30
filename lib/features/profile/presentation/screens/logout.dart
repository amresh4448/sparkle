import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sparkle/features/profile/presentation/controller/profile_controller.dart';
import 'package:sparkle/features/profile/presentation/screens/sparkle.dart';
import 'package:sparkle/theme/app_colors.dart';
import 'package:sparkle/theme/text_style.dart';
import 'package:sparkle/widgets/shrink_button.dart';

class LogoutButton extends GetView<ProfileController> {
  const LogoutButton({super.key});

  @override
  Widget build(BuildContext context) {
    return SparkleCard(
      child: ShrinkButton(
        onPressed: () => _confirmLogout(context),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 0),
          child: Center(
            child: Text(
              'Log out',
              style: AppTextStyles.bodyBold1.copyWith(color: Color(0xFFE05252)),
            ),
          ),
        ),
      ),
    );
  }

  void _confirmLogout(BuildContext context) {
    Get.dialog(
      AlertDialog(
        backgroundColor: AppColors.secondryWhite,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: Text(
          'Log out?',
          style: AppTextStyles.bodyBold2.copyWith(color: AppColors.secondryMid),
        ),
        content: Text(
          'You will be signed out of your account.',
          style: AppTextStyles.bodyBold2.copyWith(
            color: AppColors.secondryDark,
            fontSize: 14,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(
              'Cancel',
              style: AppTextStyles.bodyBold2.copyWith(
                color: AppColors.secondryDark,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              Get.back();
              controller.logout();
            },
            child: Text(
              'Log out',
              style: AppTextStyles.bodyBold2.copyWith(color: Color(0xFFE05252)),
            ),
          ),
        ],
      ),
    );
  }
}
