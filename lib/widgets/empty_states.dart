import 'package:flutter/material.dart';
import 'package:sparkle/theme/app_colors.dart';
import 'package:sparkle/theme/text_style.dart';

class EmptySection extends StatelessWidget {
  final IconData icon;
  final String message;
  final String actionLabel;
  final VoidCallback onAction;

  const EmptySection({super.key, 
    required this.icon,
    required this.message,
    required this.actionLabel,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        children: [
          Icon(icon, size: 28, color: AppColors.baseGrey),
          const SizedBox(height: 8),
          Text(
            message,
            style: AppTextStyles.bodyBold1.copyWith(
              fontSize: 13,
              color: AppColors.secondryDark.withOpacity(0.5),
            ),
          ),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: onAction,
            child: Text(
              actionLabel,
              style: AppTextStyles.bodyBold1.copyWith(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1F7F73),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
