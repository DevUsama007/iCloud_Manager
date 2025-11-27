import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../res/app_colors/app_colors.dart';
import '../res/app_text_styles/app_text_styles.dart';

Widget CustomButtonWidget(
    {double? btnWidth,
    double? btnHeight,
    required String btnTitle,
    TextStyle? appTextStyle,
    VoidCallback? onPress}) {
  return InkWell(
    borderRadius: BorderRadius.circular(20),
    onTap: onPress,
    child: Container(
      width: btnWidth ?? Get.width,
      height: btnHeight ?? 45,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10), color: AppColors.button),
      child: Center(
          child: Text(
        btnTitle,
        style: appTextStyle ?? AppTextStyles.headingStyle16light(),
      )),
    ),
  );
}
