import 'package:flutter/material.dart';
import 'package:sparkle/theme/app_colors.dart';
import 'package:sparkle/theme/text_style.dart';

class ProfileCompletionCard extends StatelessWidget {
  final int          percent;
  final String       actionLabel;
  final VoidCallback onAction;

  const ProfileCompletionCard({
    super.key,
    required this.percent,
    required this.actionLabel,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: AppColors.white.withOpacity(0.12),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppColors.white.withOpacity(0.18),
          width: 0.5,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             Text(
              'Profile completion',
              style: AppTextStyles.bodyBold1.copyWith(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '$percent% complete',
              style: AppTextStyles.bodyBold1.copyWith(
                    fontSize: 12,
                    color: Colors.white.withOpacity(0.75),
                  ),
                ),
                GestureDetector(
                  onTap: onAction,
                  child: Text(
                    actionLabel,
              style: AppTextStyles.bodyBold1.copyWith(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFFB2EDE7),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(3),
              child: LinearProgressIndicator(
                value: percent / 100,
                minHeight: 5,
                backgroundColor: Colors.white.withOpacity(0.2),
                valueColor: const AlwaysStoppedAnimation(Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
