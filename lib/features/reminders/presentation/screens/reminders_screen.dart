import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sparkle/features/reminders/presentation/controller/reminder_controller.dart';
import 'package:sparkle/features/reminders/presentation/screens/widgets/add_reminder_sheet.dart';
import 'package:sparkle/features/reminders/presentation/screens/widgets/reminder_card.dart';
import 'package:sparkle/theme/app_colors.dart';
import 'package:sparkle/theme/text_style.dart';
import 'package:sparkle/widgets/app_scaffold.dart';
import 'package:sparkle/widgets/floatingbtn.dart';

class Reminder extends GetView<ReminderController> {
  const Reminder({super.key});

  @override
  Widget build(BuildContext context) {
    final up = controller.upcoming.length;
    final done = controller.completed.length;
    return AppScaffold(
      title: 'Reminders',
      subtitle: Text(
        '$up upcoming · $done done',
        style: AppTextStyles.bodyBold2.copyWith(color: AppColors.meldWhite),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(top: 10, right: 16),
          child: AppFloatingBtn(
            size: ButtonSize.small,
            onPressed: () => _showAddSheet(context),
            icon: Icons.add,
            label: 'Add',
          ),
        ),
      ],
      appBarBottom: const PreferredSize(
        preferredSize: Size.fromHeight(0),
        child: SizedBox.shrink(),
      ),
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFF1F7F73)),
            );
          }

          // error state
          if (controller.error.value != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 40,
                    color: Colors.white.withOpacity(0.2),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    controller.error.value!,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.4),
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: controller.loadReminders,
                    child: const Text(
                      'Retry',
                      style: TextStyle(color: Color(0xFF1F7F73)),
                    ),
                  ),
                ],
              ),
            );
          }

          if (controller.reminders.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.notifications_none_outlined,
                    size: 48,
                    color: Colors.white.withOpacity(0.2),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'No reminders yet',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white.withOpacity(0.4),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Tap + to add a medication,\nappointment or follow-up',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.white.withOpacity(0.25),
                    ),
                  ),
                ],
              ),
            );
          }

          // data state
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // upcoming section
              if (controller.upcoming.isNotEmpty) ...[
                _SectionLabel(
                  label: 'Upcoming',
                  count: controller.upcoming.length,
                ),
                const SizedBox(height: 8),
                _ReminderListCard(
                  children: controller.upcoming.asMap().entries.map((e) {
                    return ReminderCard(
                      reminder: e.value,
                      showDivider: e.key < controller.upcoming.length - 1,
                    );
                  }).toList(),
                ),
                const SizedBox(height: 20),
              ],

              // completed section
              if (controller.completed.isNotEmpty) ...[
                _SectionLabel(
                  label: 'Completed',
                  count: controller.completed.length,
                ),
                const SizedBox(height: 8),
                Opacity(
                  opacity: 0.6,
                  child: _ReminderListCard(
                    children: controller.completed.asMap().entries.map((e) {
                      return ReminderCard(
                        reminder: e.value,
                        showDivider: e.key < controller.completed.length - 1,
                      );
                    }).toList(),
                  ),
                ),
              ],
            ],
          );
        }),
      ),
    );
  }

  void _showAddSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.secondryGrey.withOpacity(0.8),

      //const Color(0xFF1E2A29),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => const AddReminderSheet(),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String label;
  final int count;

  const _SectionLabel({required this.label, required this.count});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: AppTextStyles.bodyBold1.copyWith(
            color: AppColors.secondryDark,
            fontSize: 13,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(width: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.secondryBlack.withOpacity(0.6),
            shape: BoxShape.circle,
          ),
          child: Text(
            '$count',
            style: AppTextStyles.bodyBold1.copyWith(
              fontSize: 14,
              color: AppColors.white,
            ),
          ),
        ),
      ],
    );
  }
}

class _ReminderListCard extends StatelessWidget {
  final List<Widget> children;
  const _ReminderListCard({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppColors.secondryGrey.withOpacity(0.3),
          width: 0.5,
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      child: Column(children: children),
    );
  }
}
