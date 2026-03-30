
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
            color: AppColors.secondryWhite.withOpacity(0.07),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppColors.secondryDark,
          width: 0.5,
        ),
      ),
      child: child,
    );
  }
}

class ErrorState extends StatelessWidget {
  final VoidCallback onRetry;
  const ErrorState({super.key, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline,
              size: 40, color: Colors.white.withOpacity(0.2)),
          const SizedBox(height: 12),
          Text('Something went wrong',
              style: TextStyle(
                  fontSize: 15, color: Colors.white.withOpacity(0.4))),
          const SizedBox(height: 12),
          TextButton(
            onPressed: onRetry,
            child: const Text('Retry',
                style: TextStyle(color: Color(0xFF1F7F73))),
          ),
        ],
      ),
    );
  }
}