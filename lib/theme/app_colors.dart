import 'package:flutter/material.dart';


class AppColors {
  static const primaryColor = Color(0xFF1F7F73);
  static const secondryGrey = Color(0xFF1A2E2C);
  static const primary1 = Color(0xFFF4A261);
  static const primary2 = Color(0xFF2A9D8F); 
  static const secondryWhite = Color(0xFFF2F7F6);
  static const secondryBlack = Color(0xFF165C52);
  static const white = Color(0xFFFFFFFF);
  static const secondryLight = Color(0xFF8AADAA);
  static const secondryMid = Color(0xFF4A6C69);
  static const secondryDark = Color(0xFF165C52);
  static const blue = Color(0xFF1A45A0);
  static const skyBlue = Color(0xFF2196F3);
  static const baseGrey = Color(0xFFE0E0E0);
    static const grey20 = Color(0xFFE2E8F0); //#E2E8F0
  static const tratteryRed = Color(0xFFE05252);
  static const green = Color(0xFF1F7F73);
  static const succesGreen = Color(0xFF1F7F73);
  static const blueOpacity = Color(0xFF2A9D8F);
  static const meldWhite = Color(0xFFFEF0E4);
  static const tertiaryYellow = Color(0xFFF4A261);
  static const tertiaryBlue = Color(0xFF009FE2);
  static const gradient1 = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      primaryColor,
      primary2,
    ],
  );
  static const gradientAvatar = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF1F7F73),
      Color(0xFF2A9D8F),
    ],
  );

  static const preimumAvatarColor = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFFF4A261),
      Color(0xFFC47A3A),
    ],
  );
  static const LinearGradient transparentGradient = LinearGradient(
    colors: [
      Colors.transparent,
      Colors.transparent,
    ],
  );
}


