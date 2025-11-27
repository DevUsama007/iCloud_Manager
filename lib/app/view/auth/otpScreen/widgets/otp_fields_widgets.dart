import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:i_cloud_manager/app/res/app_colors/app_colors.dart';
import 'package:i_cloud_manager/app/res/app_text_styles/app_text_styles.dart';
import 'package:i_cloud_manager/app/view_model/otp_view_model.dart';

Widget otpBox(int index, BuildContext context, OtpController controller) {
  // final OtpController controller = Get.put(OtpController());
  return Container(
    width: 40,
    margin: EdgeInsets.symmetric(horizontal: 6),
    child: TextField(
      cursorColor: AppColors.cursor,
      controller: controller.controllers[index],
      focusNode: controller.focusNodes[index],
      keyboardType: TextInputType.number,
      textAlign: TextAlign.center,
      inputFormatters: [
        LengthLimitingTextInputFormatter(1),
        FilteringTextInputFormatter.digitsOnly,
      ],
      onChanged: (value) => controller.handleInput(value, index, context),
      style: AppTextStyles.customText(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: AppColors.secondaryText),
      decoration: InputDecoration(
          // fillColor: AppColors.backgroundlighGrey,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(width: 1, color: AppColors.border))),
    ),
  );
}
