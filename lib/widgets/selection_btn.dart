import 'package:flutter/material.dart';
import 'package:sparkle/theme/app_colors.dart';
import 'package:sparkle/theme/text_style.dart' show AppTextStyles;
import 'package:sparkle/widgets/shrink_button.dart';

class SelectionButton extends StatelessWidget {
  const SelectionButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.textStyle,
    this.leadingIcon,
    this.textColor = const Color.from(alpha: 1, red: 1, green: 1, blue: 1),
    required this.isSelection,
  });
  final VoidCallback onPressed;
  final String text;
  final TextStyle? textStyle;
  final IconData? leadingIcon;
  final Color textColor;
  final bool isSelection;
  @override
  Widget build(BuildContext context) {
    return ShrinkButton(
      onPressed: onPressed,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        alignment: Alignment.center,
        // width: Get.width,
        //  height: 56,
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelection ? AppColors.primary1 : Colors.transparent,
          ),
          borderRadius: BorderRadius.circular(30),
          color: AppColors.secondryLight.withOpacity(isSelection ? 1 : 0.5),), //isSelection ? AppColors.secondryGrey : AppColors.white,

          //isSelection ? AppColors.secondryGrey : AppColors.white,
        
        child: leadingIcon == null
            ? Text(text, style: textStyle ?? AppTextStyles.bodyBold2)
            : Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  
                  Text(
                    text,
                    style: textStyle ??
                        AppTextStyles.bodyBold4.copyWith(
                          color: isSelection ? AppColors.primary1 : AppColors.secondryWhite,
                        ),
                  ),
                ],
              ),
      ),
    );
  }
}