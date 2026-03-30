import 'package:flutter/material.dart';
import 'package:sparkle/theme/text_style.dart';

class SheetLabel extends StatelessWidget {
  final String text;
  const SheetLabel({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: AppTextStyles.bodyBold1.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: Colors.white.withOpacity(0.4),
      ),
    );
  }
}