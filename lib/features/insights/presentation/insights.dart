import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sparkle/features/insights/presentation/controller/insights_controller.dart';
import 'package:sparkle/features/insights/presentation/screens/widgets/insight_card.dart';
import 'package:sparkle/features/insights/presentation/screens/widgets/insight_info_banner.dart';
import 'package:sparkle/features/insights/presentation/screens/widgets/insights_summary_bar.dart';
import 'package:sparkle/routes/app_routes.dart';
import 'package:sparkle/theme/app_colors.dart';
import 'package:sparkle/theme/text_style.dart';
import 'package:sparkle/widgets/app_scaffold.dart';
import 'package:sparkle/widgets/cpi.dart';

class Insights extends GetView<InsightsController> {
  const Insights({super.key});
  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBarSpace: 12,
      title: 'Sparkle insights',
      subtitle: Text(
        'Personalised health nudges',
        style: AppTextStyles.bodyBold2.copyWith(color: AppColors.meldWhite),
      ),
      appBarBottom: const PreferredSize(
        preferredSize: Size.fromHeight(0),
        child: SizedBox.shrink(),
      ),
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading.value) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CPI(),
                  const SizedBox(height: 16),
                  Text(
                    'Analysing your health data...',
                    style: AppTextStyles.bodyBold2.copyWith(
                      color: AppColors.secondryGrey,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            );
          }

          //Error state
          if (controller.error.value != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 44,
                    color: AppColors.secondryGrey.withOpacity(0.4),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Could not load insights',
                    style: AppTextStyles.bodyBold1.copyWith(
                      fontSize: 15,
                      color: AppColors.secondryDark,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    controller.error.value!,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodyBold2.copyWith(
                      fontSize: 12,
                      color: AppColors.secondryGrey,
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextButton(
                    onPressed: controller.loadInsights,
                    child: Text(
                      'Try again',
                      style: AppTextStyles.bodyBold1.copyWith(
                        color: Color(0xFF1F7F73),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }
          if (controller.insights.isEmpty) {
            return RefreshIndicator(
              onRefresh: controller.loadInsights,
              color: const Color(0xFF1F7F73),
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  const InsightInfoBanner(),
                  const SizedBox(height: 16),
                  _AllClearCard(),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: controller.loadInsights,
            color: const Color(0xFF1F7F73),
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // disclaimer banner
                const InsightInfoBanner(),
                const SizedBox(height: 14),

                InsightsSummaryBar(
                  insightCount: controller.activeInsights.value,
                  recordCount: controller.totalRecords.value,
                ),
                const SizedBox(height: 16),

                Text(
                  '${controller.insights.length} insight${controller.insights.length > 1 ? 's' : ''} for you',
                  style: AppTextStyles.bodyBold2.copyWith(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.secondryGrey,
                    letterSpacing: 0.4,
                  ),
                ),
                const SizedBox(height: 10),
                ...controller.insights.map(
                  (insight) => InsightCard(insight: insight),
                ),

                const SizedBox(height: 24),
              ],
            ),
          );
        }),
      ),
    );
  }
}

class _AllClearCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFE6F5F3),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF5DCAA5), width: 0.5),
      ),
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: const Color(0xFF1F7F73).withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.check_circle_outline,
              size: 28,
              color: Color(0xFF1F7F73),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'All looks good!',
            style: AppTextStyles.bodyBold1.copyWith(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF04342C),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'No health nudges right now. Keep up your healthy habits and check back later.',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyBold2.copyWith(
              fontSize: 13,
              color: AppColors.green,
            ),
          ),
          const SizedBox(height: 14),
          GestureDetector(
            onTap: () => Get.toNamed(Routes.records),
            child: Text(
              'View your health records →',
              style: AppTextStyles.bodyBold2.copyWith(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.green,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
