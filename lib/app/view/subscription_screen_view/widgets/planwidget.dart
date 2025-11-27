import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:i_cloud_manager/app/customWidgets/customButtonWidget.dart';
import 'package:i_cloud_manager/app/res/app_colors/app_colors.dart';
import 'package:i_cloud_manager/app/res/app_text_styles/app_text_styles.dart';

Widget PlanWidget() {
  return Container(
    height: 65,
    // color: Colors.red,
    child: Stack(
      children: [
        Positioned(
            child: Divider(
          color: AppColors.divider,
        ).paddingOnly(top: 30)),
        Positioned(
          top: 13,
          left: Get.width * 0.25,
          child: Center(
            child: Container(
              width: 120,
              height: 50,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: AppColors.divider),
              child: Center(
                child: Text(
                  'Plan',
                  style: AppTextStyles.headingStyle14light(),
                ),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
