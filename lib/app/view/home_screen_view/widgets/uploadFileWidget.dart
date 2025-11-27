import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:i_cloud_manager/app/customWidgets/customButtonWidget.dart';
import 'package:i_cloud_manager/app/res/app_colors/app_colors.dart';
import 'package:i_cloud_manager/app/res/app_text_styles/app_text_styles.dart';

Widget UploadFileWidget(
  VoidCallback ontap,
) {
  return InkWell(
    onTap: ontap,
    child: Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: AppColors.backgroundGrey.withOpacity(0.9)),
      child: Row(
        children: [
          Icon(
            Icons.add,
            color: AppColors.icon,
            size: 30,
          ),
          Text(
            'New',
            style: AppTextStyles.headingStyle16light(),
          )
        ],
      ).paddingSymmetric(horizontal: 10, vertical: 10),
    ),
  );
}
