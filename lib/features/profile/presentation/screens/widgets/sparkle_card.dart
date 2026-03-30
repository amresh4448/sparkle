import 'package:flutter/material.dart';
import 'package:sparkle/theme/app_colors.dart';

class SparkleCard extends StatelessWidget {
  final Widget child;
  const SparkleCard({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.secondryDark.withOpacity(0.05),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppColors.secondryDark.withOpacity(0.07),
          width: 0.5,
        ),
      ),
      child: child,
    );
  }
}