import 'package:flutter/material.dart';
import 'package:sparkle/features/reminders/data/models/remainder_enum.dart';
import 'package:sparkle/features/reminders/data/models/reminder_model.dart';
import 'package:sparkle/features/reminders/presentation/controller/reminder_controller.dart';
import 'package:get/get.dart';
import 'package:sparkle/theme/app_colors.dart';
import 'package:sparkle/theme/text_style.dart';
import 'package:sparkle/widgets/app_divider.dart';

class ReminderCard extends GetView<ReminderController> {
  final ReminderModel reminder;
  final bool showDivider;

  const ReminderCard({
    super.key,
    required this.reminder,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    final isOverdue = controller.isReminderOverdue(reminder);

    return Dismissible(
      key: Key(reminder.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 16),
        decoration: BoxDecoration(
          color: const Color(0xFFE05252).withOpacity(0.15),
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(
          Icons.delete_outline,
          color: Color(0xFFE05252),
          size: 20,
        ),
      ),
      onDismissed: (_) => controller.deleteReminder(reminder.id),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 11),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: reminder.isDone
                        ? AppColors.green
                        : reminder.type.iconBg,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    reminder.type.icon,
                    size: 19,
                    color: reminder.isDone
                        ? AppColors.white
                        : reminder.type.iconColor,
                  ),
                ),
                const SizedBox(width: 12),

                // text
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        reminder.title,
                        style: AppTextStyles.bodyBold1.copyWith(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: reminder.isDone
                              ? AppColors.primary1.withOpacity(0.8)
                              : AppColors.primaryColor.withOpacity(0.8),

                          decoration: reminder.isDone
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                          decorationColor: Colors.white.withOpacity(0.3),
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '${reminder.type.label} · ${controller.formatDueDate(reminder.dueAt)}',
                        style: AppTextStyles.bodyBold1.copyWith(
                          fontSize: 12,
                          color: isOverdue
                              ? const Color(0xFFE05252).withOpacity(0.8)
                              : AppColors.secondryGrey.withOpacity(0.5),
                        ),
                      ),
                    ],
                  ),
                ),

                GestureDetector(
                  onTap: () =>
                      controller.toggleDone(reminder.id, reminder.isDone),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: reminder.isDone
                          ? AppColors.green
                          : Colors.transparent,
                      border: Border.all(
                        color: reminder.isDone
                            ? const Color(0xFF1F7F73)
                            : AppColors.secondryGrey.withOpacity(0.25),
                        width: 1.5,
                      ),
                    ),
                    child: reminder.isDone
                        ? const Icon(Icons.check, size: 13, color: Colors.white)
                        : null,
                  ),
                ),
              ],
            ),
          ),
          if (showDivider)
            AppDivider(
              height: 0.5,
              color: AppColors.secondryGrey.withOpacity(0.5),
            ),
        ],
      ),
    );
  }
}
