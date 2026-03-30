import 'package:flutter/material.dart';
import 'package:sparkle/theme/app_colors.dart';


class AppFloatingBtn extends StatelessWidget {
  const AppFloatingBtn({
    super.key,
    required this.onPressed,
    this.icon,
    this.label,
    this.backgroundColor,
    this.size = ButtonSize.regular,
    this.borderRadius,
    this.padding,
  });

  final VoidCallback onPressed;
  final IconData? icon;
  final String? label;
  final Color? backgroundColor;
  final ButtonSize size;
  final BorderRadius? borderRadius;
  final EdgeInsets? padding;

  @override
  Widget build(BuildContext context) {
    final isSmall = size == ButtonSize.small;

    final content = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) Icon(icon, size: isSmall ? 18 : 22, color: AppColors.grey20,),
        if (icon != null && label != null) const SizedBox(width: 2),
        if (label != null)
          Text(
            label!,
            style: TextStyle(
              fontSize: isSmall ? 12 : 15,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
      ],
    );

    return ElevatedButton(
      
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        visualDensity: VisualDensity.compact,
        splashFactory: NoSplash.splashFactory,
        elevation:0 ,
        backgroundColor: backgroundColor ?? AppColors.secondryLight,
        padding: padding ??
            EdgeInsets.symmetric(
              horizontal: isSmall ? 8 : 16,
              vertical: isSmall ? 4 : 4,
            ),
        shape: RoundedRectangleBorder(
          borderRadius: borderRadius ?? BorderRadius.circular(12),
        ),
      ),
      child: content,
    );
  }
}

enum ButtonSize { small, regular }