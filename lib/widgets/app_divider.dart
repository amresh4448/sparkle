import 'package:flutter/cupertino.dart';
import 'package:sparkle/theme/app_colors.dart';

class AppDivider extends StatelessWidget {
  final double? height;
  final Color? color;
  final bool isHorizontal;
  final double? width;

  const AppDivider({super.key, this.height = 1, this.color = AppColors.secondryGrey, this.isHorizontal = true, this.width = 1});

  @override
  Widget build(BuildContext context) {
    return isHorizontal
        ? Container(
            height: height,
            width: MediaQuery.sizeOf(context).width,
            color: color,
          )
        : Container(
            height: height,
            width: width,
            color: color,
          );
  }
}
