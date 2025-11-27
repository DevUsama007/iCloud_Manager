import 'package:flutter/material.dart';
import 'package:i_cloud_manager/app/res/app_colors/app_colors.dart';

import '../app_fonts/app_fonts.dart';

class AppTextStyles {
  AppTextStyles._();
  static TextStyle customText({
    Color? color,
    FontWeight fontWeight = FontWeight.normal,
    double letterSpacing = 0,
    double fontSize = 12,
    double? height,
    String? fontfamily,
  }) {
    return TextStyle(
      fontFamily: fontfamily ?? AppFonts.roboto,
      color: color ?? AppColors.primaryText,
      fontSize: fontSize,
      fontWeight: fontWeight,
      letterSpacing: letterSpacing,
      height: height,
    );
  }

  static TextStyle headingStyle22() {
    return TextStyle(
      fontFamily: AppFonts.roboto,
      color: AppColors.primaryText,
      fontSize: 22,
      fontWeight: FontWeight.bold,
    );
  }

  static TextStyle headingStyle16() {
    return TextStyle(
      fontFamily: AppFonts.roboto,
      color: AppColors.primaryText,
      fontSize: 16,
      fontWeight: FontWeight.bold,
    );
  }

  static TextStyle headingStyle16light() {
    return TextStyle(
      fontFamily: AppFonts.roboto,
      color: AppColors.primaryText.withOpacity(0.7),
      fontSize: 16,
      fontWeight: FontWeight.w400,
    );
  }

  static TextStyle headingStyle14light() {
    return TextStyle(
      fontFamily: AppFonts.roboto,
      color: AppColors.primaryText.withOpacity(0.7),
      fontSize: 14,
      fontWeight: FontWeight.w400,
    );
  }

  static TextStyle headingStyle14lightpro() {
    return TextStyle(
      fontFamily: AppFonts.roboto,
      color: AppColors.primaryText.withOpacity(0.5),
      fontSize: 14,
      fontWeight: FontWeight.w400,
    );
  }

  static TextStyle headingStyle14lightpro2() {
    return TextStyle(
      fontFamily: AppFonts.roboto,
      color: AppColors.primaryText.withOpacity(0.2),
      fontSize: 14,
      fontWeight: FontWeight.w400,
    );
  }

  static TextStyle subheadingStyle12light() {
    return TextStyle(
      fontFamily: AppFonts.roboto,
      color: AppColors.primaryText.withOpacity(0.6),
      fontSize: 12,
      fontWeight: FontWeight.w400,
    );
  }
}
