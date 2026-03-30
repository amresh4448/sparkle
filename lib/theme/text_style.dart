import 'package:flutter/material.dart';
import 'package:sparkle/theme/app_colors.dart';

class AppTextStyles {
  static String fontFamilyGabarito = 'Gabarito';
  static String fontFamilyHeptaSlab = 'HeptaSlab';

  static TextStyle heading4 = TextStyle(
    color: AppColors.secondryBlack,
    fontWeight: FontWeight.w600,
    fontSize: 20,
    fontFamily: fontFamilyGabarito,
  );
  static TextStyle heading2 = TextStyle(
    color: AppColors.primary1,
    fontWeight: FontWeight.w600,
    fontSize: 30,
    fontFamily: fontFamilyGabarito,
  );
  static TextStyle heading3 = TextStyle(
    color: AppColors.primary1,
    fontWeight: FontWeight.w600,
    fontSize: 24,
    fontFamily: fontFamilyGabarito,
  );
  static TextStyle heading1 = TextStyle(
    color: AppColors.primary1,
    fontWeight: FontWeight.w600,
    fontSize: 36,
    fontFamily: fontFamilyGabarito,
  );
  static TextStyle bodyBold1 = TextStyle(
    color: AppColors.white,
    fontWeight: FontWeight.w600,
    fontSize: 18,
    fontFamily: fontFamilyGabarito,
  );
  static TextStyle bodyBold2 = TextStyle(
    color: AppColors.white,
    fontWeight: FontWeight.w400,
    fontSize: 16,
    fontFamily: fontFamilyGabarito,
  );


  static TextStyle bodyBold4 = TextStyle(
    color: AppColors.secondryWhite,
    fontWeight: FontWeight.w400,
    fontSize: 12,
    fontFamily: fontFamilyGabarito,
  );
  static TextStyle gamingBody = TextStyle(
    color: AppColors.white,
    fontWeight: FontWeight.w400,
    fontSize: 16,
    fontFamily: fontFamilyHeptaSlab,
  );
  static TextStyle heptaSlab = TextStyle(
    color: AppColors.white,
    fontWeight: FontWeight.w400,
    fontSize: 12,
    fontFamily: fontFamilyHeptaSlab,
  );
}
