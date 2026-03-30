import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sparkle/features/profile/data/models/dependent.dart';
import 'package:sparkle/features/profile/data/repository/profile_repository.dart';
import 'package:sparkle/features/profile/presentation/controller/add_dependent_controller.dart';
import 'package:sparkle/features/profile/presentation/screens/sparkle.dart';
import 'package:sparkle/features/profile/presentation/screens/widgets/avatra_prview.dart';
import 'package:sparkle/features/profile/presentation/screens/widgets/field_label.dart';
import 'package:sparkle/theme/app_colors.dart';
import 'package:sparkle/theme/text_style.dart';
import 'package:sparkle/widgets/app_input_box.dart';
import 'package:sparkle/widgets/app_scaffold.dart';
import 'package:sparkle/widgets/cpi.dart';

class AddDependentScreen extends StatelessWidget {
  final Dependent? existing;
  const AddDependentScreen({super.key, this.existing});
  get controller => Get.find<AddDependentController>();

  @override
  Widget build(BuildContext context) {
    Get.put(AddDependentController(existing: existing));
    return AppScaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF1F7F73),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: AppColors.white,
            size: 18,
          ),
          onPressed: () => Get.back(),
        ),
        title: Text(
          existing != null ? 'Edit dependent' : 'Add dependent',
          style: AppTextStyles.bodyBold1.copyWith(
            color: AppColors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          Obx(
            () => controller.isSaving.value
                ? const Padding(
                    padding: EdgeInsets.all(16),
                    child: SizedBox(width: 20, height: 20, child: CPI()),
                  )
                : TextButton(
                    onPressed: controller.save,
                    child: Text(
                      'Save',
                      style: AppTextStyles.bodyBold1.copyWith(
                        color: AppColors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
          ),
        ],
      ),
      body: SafeArea(
        child: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              AvatarPreview(),
              const SizedBox(height: 20),
              SparkleCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppInputBox(
                      placeHolder: 'Full name',
                      hintText: 'e.g. Arjun Sharma',
                      controller: controller.nameController,
                      onChanged: (_) => controller.nameError(null),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              SparkleCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FieldLabel('Relation'),
                    const SizedBox(height: 10),
                    Obx(
                      () => Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: controller.relations.map<Widget>((rel) {
                          final selected =
                              controller.selectedRelation.value == rel;

                          return GestureDetector(
                            onTap: () => controller.selectRelation(rel),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 150),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: selected
                                    ? const Color(0xFF1F7F73)
                                    : AppColors.secondryMid.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: selected
                                      ? const Color(0xFF1F7F73)
                                      : AppColors.secondryMid.withOpacity(0.15),
                                  width: 0.5,
                                ),
                              ),
                              child: Text(
                                rel,
                                style: AppTextStyles.bodyBold2.copyWith(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  color: selected
                                      ? Colors.white
                                      : AppColors.secondryMid.withOpacity(0.8),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              SparkleCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FieldLabel('Date of birth'),
                    const SizedBox(height: 6),
                    Obx(
                      () => GestureDetector(
                        onTap: () => _pickDob(context),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 13,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.grey20,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: controller.dobError.value != null
                                  ? const Color(0xFFE05252).withOpacity(0.5)
                                  : Colors.transparent,
                              width: 0.5,
                            ),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.cake_outlined,
                                size: 16,
                                color: AppColors.green,
                              ),
                              const SizedBox(width: 10),
                              Text(
                                controller.selectedDob.value != null
                                    ? controller.dobController.text
                                    : 'Select date of birth',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: controller.selectedDob.value != null
                                      ? AppColors.secondryDark
                                      : AppColors.secondryDark,
                                ),
                              ),
                              const Spacer(),
                              Icon(
                                Icons.chevron_right,
                                size: 16,
                                color: AppColors.secondryDark,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Obx(
                      () => controller.dobError.value != null
                          ? Padding(
                              padding: const EdgeInsets.only(top: 5),
                              child: Text(
                                controller.dobError.value!,
                                style: AppTextStyles.bodyBold1.copyWith(
                                  fontSize: 11,
                                  color: Color(0xFFE05252),
                                ),
                              ),
                            )
                          : const SizedBox(),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              SparkleCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppInputBox(
                      controller: controller.bloodGroupController,
                      placeHolder: 'Blood group (optional)',
                      hintText: 'e.g. B+',
                    ),

                    const SizedBox(height: 14),

                    AppInputBox(
                      controller: controller.allergiesController,
                      placeHolder: 'Allergies (optional)',
                      hintText: 'e.g. Penicillin',
                      maxline: 2,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              Obx(
                () => SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: controller.isSaving.value
                        ? null
                        : controller.save,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1F7F73),
                      disabledBackgroundColor: const Color(
                        0xFF1F7F73,
                      ).withOpacity(0.4),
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
                              backgroundColor: AppColors.blueOpacity,
                              strokeWidth: 2.5,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                AppColors.tertiaryBlue,
                              ),
                            ),
                          )
                        : Text(
                            existing != null
                                ? 'Update dependent'
                                : 'Add dependent',
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                  ),
                ),
              ),

              // Delete button (edit mode only)
              if (existing != null) ...[
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: OutlinedButton(
                    onPressed: () => _confirmDelete(context),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(
                        color: Color(0xFFE05252),
                        width: 0.5,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: Text(
                      'Remove dependent',
                      style: AppTextStyles.bodyBold1.copyWith(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFFE05252),
                      ),
                    ),
                  ),
                ),
              ],

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pickDob(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate:
          controller.selectedDob.value ??
          DateTime.now().subtract(const Duration(days: 365 * 10)),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (ctx, child) => Theme(
        data: ThemeData.dark().copyWith(
          colorScheme: const ColorScheme.dark(
            primary: Color(0xFF1F7F73),
            surface: Color(0xFF1E2A29),
          ),
          dialogBackgroundColor: const Color(0xFF1E2A29),
        ),
        child: child!,
      ),
    );
    if (picked != null) controller.selectDob(picked);
  }

  void _confirmDelete(BuildContext context) {
    Get.dialog(
      AlertDialog(
        backgroundColor: const Color(0xFF1E2A29),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: Text(
          'Remove ${existing!.name}?',
          style: AppTextStyles.bodyBold1.copyWith(
            color: AppColors.secondryDark.withOpacity(0.5),
            fontSize: 16,
          ),
        ),
        content: Text(
          'This will remove ${existing!.name} as a dependent. Their records will not be deleted.',
          style: AppTextStyles.bodyBold2.copyWith(
            color: AppColors.secondryDark.withOpacity(0.5),
            fontSize: 13,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(
              'Cancel',
              style: TextStyle(color: Colors.white.withOpacity(0.5)),
            ),
          ),
          TextButton(
            onPressed: () async {
              Get.back();
              try {
                await Get.find<ProfileRepository>().deleteDependent(
                  existing!.id,
                );
                Get.back(result: true);
                Get.snackbar(
                  'Removed',
                  '${existing!.name} has been removed',
                  backgroundColor: const Color(0xFFE05252),
                  colorText: Colors.white,
                  snackPosition: SnackPosition.BOTTOM,
                  margin: const EdgeInsets.all(16),
                  borderRadius: 12,
                );
              } catch (e) {
                Get.snackbar(
                  'Error',
                  'Failed to remove dependent',
                  backgroundColor: const Color(0xFFE05252),
                  colorText: Colors.white,
                );
              }
            },
            child: const Text(
              'Remove',
              style: TextStyle(color: Color(0xFFE05252)),
            ),
          ),
        ],
      ),
    );
  }
}
