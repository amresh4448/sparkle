import 'package:flutter/material.dart';
import 'package:sparkle/theme/app_colors.dart';
import 'package:sparkle/theme/text_style.dart';

class FieldLabel extends StatelessWidget {
  final String text;
  const FieldLabel(this.text, {super.key});
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: AppTextStyles.bodyBold1.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: AppColors.secondryDark,
        letterSpacing: 0.4,
      ),
    );
  }
}
