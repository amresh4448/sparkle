import 'package:flutter/material.dart';
import 'package:sparkle/theme/app_colors.dart';

class LoadingShimmer extends StatelessWidget {
  const LoadingShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Center(child: SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: AppColors.green, strokeWidth: 2))),
    );
  }
}