import 'package:flutter/material.dart';
import 'package:sparkle/theme/app_colors.dart';
import 'package:sparkle/theme/text_style.dart';
import 'package:sparkle/widgets/shrink_button.dart';


class AppOutlinedButton extends StatelessWidget {
  const AppOutlinedButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.textStyle,
    this.textColor = AppColors.primary1,
    required this.isSelection,
    this.padding,
    this.height,
    this.width,
  });
  final VoidCallback onPressed;
  final String text;
  final TextStyle? textStyle;
  final Color textColor;
  final bool isSelection;
  final EdgeInsets? padding;
  final double? height;
  final double? width;
  @override
  Widget build(BuildContext context) {
    return ShrinkButton(
      onPressed: onPressed,
      child: Container(
        height: height,
        width: width,
        padding: padding ?? EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelection ? AppColors.primaryColor : AppColors.secondryMid,
          ),
          borderRadius: BorderRadius.circular(8),
          color: AppColors.primaryColor,
        ),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: textStyle ??
              AppTextStyles.bodyBold4.copyWith(
                color: isSelection ? AppColors.primary1 : AppColors.secondryWhite,
              ),
        ),
      ),
    );
  }
}
