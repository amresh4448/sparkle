import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sparkle/features/reminders/data/models/remainder_enum.dart';
import 'package:sparkle/features/reminders/presentation/controller/reminder_controller.dart';
import 'package:sparkle/features/reminders/presentation/screens/widgets/sheet_lebel.dart';
import 'package:sparkle/theme/app_colors.dart';
import 'package:sparkle/theme/text_style.dart';
import 'package:sparkle/widgets/app_input_box.dart';

class AddReminderSheet extends GetView<ReminderController> {
  const AddReminderSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 20),

          const Text(
            'New reminder',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),

          AppInputBox(
            placeHolder: 'Title',
            hintText: 'e.g. Vitamin D — 2 tablets',
            controller: controller.titleController,
          ),

          Obx(
            () => controller.titleError.value != null
                ? Padding(
                    padding: const EdgeInsets.only(top: 5),
                    child: Text(
                      controller.titleError.value!,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFFE05252),
                      ),
                    ),
                  )
                : const SizedBox(),
          ),
          const SizedBox(height: 16),

          SheetLabel(text: 'Type'),
          const SizedBox(height: 8),
          Obx(
            () => Row(
              children: ReminderType.values.map((t) {
                final selected = controller.selectedType.value == t;
                return Expanded(
                  child: GestureDetector(
                    onTap: () => controller.selectType(t),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: selected
                            ? t.iconBg
                            : Colors.white.withOpacity(0.06),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: selected
                              ? t.iconColor.withOpacity(0.4)
                              : Colors.transparent,
                          width: 0.5,
                        ),
                      ),
                      child: Column(
                        children: [
                          Icon(
                            t.icon,
                            size: 18,
                            color: selected
                                ? t.iconColor
                                : Colors.white.withOpacity(0.5),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            t.label,
                            style: AppTextStyles.bodyBold1.copyWith(
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                              color: selected ? t.iconColor : AppColors.grey20,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 16),
          SheetLabel(text: 'Date & time'),
          const SizedBox(height: 8),
          Obx(
            () => GestureDetector(
              onTap: () => _pickDateTime(context),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: AppColors.grey20,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.calendar_today_outlined,
                      size: 16,
                      color: Color(0xFF1F7F73),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      controller.formatDueDate(controller.selectedDueAt.value),
                      style: AppTextStyles.bodyBold1.copyWith(
                        fontSize: 14,
                        color: AppColors.secondryDark,
                      ),
                    ),
                    const Spacer(),
                    Icon(
                      Icons.chevron_right,
                      size: 16,
                      color: AppColors.secondryDark.withOpacity(0.5),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),

          AppInputBox(
            placeHolder: 'Notes (optional)',
            hintText: 'e.g. Take with food',
            controller: controller.notesController,
            maxline: 2,
          ),

          const SizedBox(height: 24),

          Obx(
            () => SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: controller.isSaving.value
                    ? null
                    : controller.saveReminder,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1F7F73),
                  disabledBackgroundColor: const Color(
                    0xFF1F7F73,
                  ).withOpacity(0.4),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: 0,
                ),
                child: controller.isSaving.value
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : const Text(
                        'Add reminder',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _pickDateTime(BuildContext context) async {
    final date = await showDatePicker(
      context: context,
      initialDate: controller.selectedDueAt.value,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (ctx, child) => Theme(
        data: ThemeData.dark().copyWith(
          colorScheme: const ColorScheme.dark(
            primary: Color(0xFF1F7F73),
            surface: Color(0xFF1E2A29),
          ),
        ),
        child: child!,
      ),
    );
    if (date != null && context.mounted) {
      final time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(controller.selectedDueAt.value),
        builder: (ctx, child) => Theme(
          data: ThemeData.dark().copyWith(
            colorScheme: const ColorScheme.dark(primary: Color(0xFF1F7F73)),
          ),
          child: child!,
        ),
      );
      if (time != null) {
        controller.selectDueAt(
          DateTime(date.year, date.month, date.day, time.hour, time.minute),
        );
      }
    }
  }
}
