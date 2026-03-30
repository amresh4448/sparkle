import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sparkle/core/utils/greetings.dart';
import 'package:sparkle/features/home/presentation/controllers/home_controller.dart';
import 'package:sparkle/features/home/presentation/screens/profile_completion_card.dart';
import 'package:sparkle/features/insights/data/models/insight_model.dart';
import 'package:sparkle/features/records/data/models/record_model.dart';
import 'package:sparkle/features/reminders/data/models/remainder_enum.dart';
import 'package:sparkle/routes/app_routes.dart';
import 'package:sparkle/theme/app_colors.dart';
import 'package:sparkle/theme/text_style.dart';
import 'package:sparkle/widgets/app_scaffold.dart';
import 'package:sparkle/widgets/empty_states.dart';
import 'package:sparkle/widgets/loading_shimmer.dart';
import 'package:sparkle/widgets/sparkle_badge.dart';
import 'package:sparkle/widgets/sparkle_card.dart';
import 'package:sparkle/widgets/sparkle_insight_card.dart';
import 'package:sparkle/widgets/sparkle_item.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: getGreeting(DateTime.now()),
      subtitle: Obx(
        () => Text(
          controller.isLoadingProfile.value
              ? 'Loading...'
              : '${controller.userName.value}, have a nice day!',
          style: AppTextStyles.bodyBold2.copyWith(color: AppColors.meldWhite),
        ),
      ),
      actions: [
        Obx(
          () => CircleAvatar(
            backgroundColor: AppColors.grey20.withOpacity(0.5),
            radius: 18,
            child: Text(
              controller.userInitials.value.isEmpty
                  ? '?'
                  : controller.userInitials.value,
              style: AppTextStyles.bodyBold2.copyWith(
                color: AppColors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
      ],

      appBarBottom: PreferredSize(
        preferredSize: const Size.fromHeight(130),
        child: Padding(
          padding: const EdgeInsets.only(
            left: 16,
            right: 16,
            bottom: 0,
            top: 12,
          ),
          child: Obx(
            () => ProfileCompletionCard(
              percent: controller.profilePercent.value,
              actionLabel: controller.profileActionLabel.value,
              onAction: () => Get.toNamed(Routes.profile),
            ),
          ),
        ),
      ),

      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: controller.loadDashboard,
          color: AppColors.green,
          backgroundColor: AppColors.white,
          child: ListView(
            padding: const EdgeInsets.all(12),
            children: [
              _UpcomingRemindersSection(),
              const SizedBox(height: 12),
              _RecentRecordsSection(),
              const SizedBox(height: 8),
              _InsightsSection(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _UpcomingRemindersSection extends GetView<HomeController> {
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoadingReminders.value) {
        return SparkleCard(
          title: 'Upcoming reminders',
          child: LoadingShimmer(),
        );
      }

      if (controller.upcomingReminders.isEmpty) {
        return SparkleCard(
          title: 'Upcoming reminders',
          child: EmptySection(
            icon: Icons.notifications_none_outlined,
            message: 'No upcoming reminders',
            actionLabel: 'Add reminder',
            onAction: () => Get.toNamed(Routes.reminders),
          ),
        );
      }

      return SparkleCard(
        title: 'Upcoming reminders',
        child: Column(
          children: [
            const SizedBox(height: 12),
            ...controller.upcomingReminders.asMap().entries.map((e) {
              final reminder = e.value;
              final isLast = e.key == controller.upcomingReminders.length - 1;
              final badgeLabel = controller.reminderBadgeLabel(reminder);
              final badgeType = badgeLabel == 'Today'
                  ? BadgeType.today
                  : badgeLabel == 'Overdue'
                  ? BadgeType.info
                  : BadgeType.soon;

              return SparkleListItem(
                iconBg: reminder.type.iconBg,
                iconColor: reminder.type.iconColor,
                icon: reminder.type.icon,
                title: reminder.title,
                subtitle: controller.reminderSubtitle(reminder),
                showDivider: !isLast,
                badge: SparkleBadge(label: badgeLabel, type: badgeType),
              );
            }),
          ],
        ),
      );
    });
  }
}

class _RecentRecordsSection extends GetView<HomeController> {
  _RecordStyle _styleFor(RecordModel r) {
    switch (r.category) {
      case 'labReport':
        return _RecordStyle(
          iconBg: const Color(0x26F4A261),
          iconColor: const Color(0xFFF4A261),
          icon: Icons.science_outlined,
        );
      case 'prescription':
        return _RecordStyle(
          iconBg: const Color(0x26534AB7),
          iconColor: const Color(0xFF534AB7),
          icon: Icons.medication_outlined,
        );
      case 'vaccination':
        return _RecordStyle(
          iconBg: const Color(0x261F7F73),
          iconColor: const Color(0xFF1F7F73),
          icon: Icons.vaccines_outlined,
        );
      default:
        return _RecordStyle(
          iconBg: AppColors.tratteryRed.withOpacity(0.5),
          iconColor: AppColors.secondryWhite,
          icon: Icons.description_outlined,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoadingRecords.value) {
        return SparkleCard(title: 'Recent records', child: LoadingShimmer());
      }

      if (controller.recentRecords.isEmpty) {
        return SparkleCard(
          title: 'Recent records',
          child: EmptySection(
            icon: Icons.folder_outlined,
            message: 'No records added yet',
            actionLabel: 'Add record',
            onAction: () => Get.toNamed(Routes.addRecord),
          ),
        );
      }

      return SparkleCard(
        title: 'Recent records',
        child: Column(
          children: controller.recentRecords.asMap().entries.map((e) {
            final record = e.value;
            final isLast = e.key == controller.recentRecords.length - 1;
            final style = _styleFor(record);

            return SparkleListItem(
              iconBg: style.iconBg,
              iconColor: style.iconColor,
              icon: style.icon,
              title: record.title,
              subtitle: controller.recordSubtitle(record),
              showDivider: !isLast,
            );
          }).toList(),
        ),
      );
    });
  }
}

class _RecordStyle {
  final Color iconBg;
  final Color iconColor;
  final IconData icon;
  const _RecordStyle({
    required this.iconBg,
    required this.iconColor,
    required this.icon,
  });
}

class _InsightsSection extends GetView<HomeController> {
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoadingInsights.value) {
        return const SizedBox.shrink();
      }

      if (controller.insights.isEmpty) {
        return const SizedBox.shrink();
      }

      final visible = controller.insights.take(2).toList();

      return Column(
        children: visible
            .map(
              (insight) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: SparkleInsightCard(
                  label: insight.type.label,
                  title: insight.title,
                  actionText: insight.actionText,
                  onTap: insight.onTap,
                ),
              ),
            )
            .toList(),
      );
    });
  }
}
