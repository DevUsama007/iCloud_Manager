import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../res/app_colors/app_colors.dart';
import '../res/app_text_styles/app_text_styles.dart';

Widget CustomTextFieldWidget(
    {String? hintText,
    Widget? suffixIcon,
    bool? obscureText,
    required TextEditingController controller}) {
  return TextField(
    cursorColor: AppColors.cursor,
    style: AppTextStyles.headingStyle14light(),
    controller: controller,
    obscureText: obscureText ?? false,
    obscuringCharacter: '*',
    decoration: InputDecoration(
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide.none,
        borderRadius: BorderRadius.circular(13.0),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(13.0),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(13),
        borderSide: BorderSide(
            color: AppColors.border, width: 2), // hides the border line
      ),
      border: InputBorder.none,
      filled: true,
      suffixIcon: suffixIcon,
      fillColor: AppColors.textFieldBackgroundColor,
      hintStyle: AppTextStyles.headingStyle14lightpro2(),
      hintText: hintText ?? 'Enter text',
      contentPadding: EdgeInsets.symmetric(
        horizontal: 10, // padding left-right
        // 👈 increase/decrease height
      ),
    ),
  );
}
