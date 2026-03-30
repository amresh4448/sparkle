import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sparkle/features/profile/presentation/controller/profile_controller.dart';
import 'package:sparkle/features/profile/presentation/screens/dependents_card.dart';
import 'package:sparkle/features/profile/presentation/screens/logout.dart';
import 'package:sparkle/features/profile/presentation/screens/my_details_card.dart';
import 'package:sparkle/features/profile/presentation/screens/profile_appbar.dart';
import 'package:sparkle/features/profile/presentation/screens/settings.dart';
import 'package:sparkle/features/profile/presentation/screens/sparkle.dart';
import 'package:sparkle/theme/app_colors.dart';

class Profile extends GetView<ProfileController> {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(
            child: CircularProgressIndicator(color: AppColors.green),
          );
        }
        if (controller.error.value != null) {
          return ErrorState(onRetry: controller.loadData);
        }
        return _ProfileBody();
      }),
    );
  }
}

class _ProfileBody extends GetView<ProfileController> {
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        ProfileAppBar(),
        SliverPadding(
          padding: const EdgeInsets.all(16),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              MyDetailsCard(),
              const SizedBox(height: 14),
              DependentsCard(),
              const SizedBox(height: 14),
              SettingsCard(),
              const SizedBox(height: 14),
              LogoutButton(),
              const SizedBox(height: 24),
            ]),
          ),
        ),
      ],
    );
  }
}
