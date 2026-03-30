import 'package:flutter/material.dart';
import 'package:sparkle/theme/app_colors.dart';

class CPI extends StatelessWidget {
  final bool isLoading;
  const CPI({super.key, this.isLoading = false});

  @override
  Widget build(BuildContext context) {
    if (!isLoading) return const SizedBox.shrink();

    return Stack(
      children: [
        Positioned.fill(
          child: Opacity(
            opacity: 0.5,
            child: ModalBarrier(
              dismissible: false,
              color: Colors.black,
            ),
          ),
        ),
        const Center(
          child: SizedBox(
            width: 30,
            height: 30,
            child: CircularProgressIndicator(
              backgroundColor: AppColors.blueOpacity,
              strokeWidth: 2.5,
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.tertiaryBlue),
            ),
          ),
        ),
      ],
    );
  }
}


