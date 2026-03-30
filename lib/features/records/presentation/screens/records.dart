import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sparkle/features/records/data/models/health_recod.dart';
import 'package:sparkle/features/records/presentation/controllers/records_controller.dart';
import 'package:sparkle/features/records/presentation/screens/record_list.dart';
import 'package:sparkle/routes/app_routes.dart';
import 'package:sparkle/theme/app_colors.dart';
import 'package:sparkle/theme/text_style.dart';
import 'package:sparkle/widgets/app_scaffold.dart';
import 'package:sparkle/widgets/cpi.dart';
import 'package:sparkle/widgets/floatingbtn.dart';
import 'package:sparkle/widgets/selection_btn.dart';

class Records extends GetView<RecordsController> {
  const Records({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Health Vault',
      subtitle: Obx(
        () => Text(
          '${controller.records.length} records',
          style: AppTextStyles.bodyBold2.copyWith(color: AppColors.meldWhite),
        ),
      ),

      actions: [
        AppFloatingBtn(
          size: ButtonSize.small,
          onPressed: () => Get.toNamed(Routes.addRecord),
          icon: Icons.add,
          label: 'Add',
        ),
        const SizedBox(width: 8),
      ],
      appBarBottom: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: Container(
          margin: const EdgeInsets.only(bottom: 6),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: RecordCategory.values
                  .map(
                    (cat) => Padding(
                      padding: const EdgeInsets.only(right: 16),
                      child: SelectionButton(
                        onPressed: () {},
                        text: cat.label,
                        isSelection: false,
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Obx(() {
            if (controller.isLoading.value) {
              return const Center(child: CPI());
            }
            // error state
            if (controller.error.value != null) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      controller.error.value!,
                      style: AppTextStyles.bodyBold1.copyWith(
                        color: AppColors.secondryBlack.withOpacity(0.9),
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: controller.loadRecords,
                      child: const Text(
                        'Retry',
                        style: TextStyle(color: Color(0xFF1F7F73)),
                      ),
                    ),
                  ],
                ),
              );
            }
            if (controller.records.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.folder_outlined,
                      size: 48,
                      color: Colors.white.withOpacity(0.2),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'No records yet',
                      style: AppTextStyles.bodyBold1.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.secondryBlack.withOpacity(0.4),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Tap + to add your first health record',
                      style: AppTextStyles.bodyBold1.copyWith(
                        fontSize: 13,
                        color: AppColors.secondryBlack.withOpacity(0.25),
                      ),
                    ),
                  ],
                ),
              );
            }
            return SingleChildScrollView(
              child: RecordListCard(
                records: controller.records
                    .map(
                      (r) => HealthRecord(
                        id: r.id,
                        title: r.title,
                        category: RecordCategory.values.firstWhere(
                          (e) => e.name == r.category,
                          orElse: () => RecordCategory.labReport,
                        ),
                        date: r.date.toIso8601String(),
                        provider: r.provider,
                        isShared: r.isShareable,
                      ),
                    )
                    .toList(),
              ),
            );
          }),
        ),
      ),
    );
  }
}
