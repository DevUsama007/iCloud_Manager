import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:i_cloud_manager/app/res/app_assets/app_assets.dart';
import 'package:i_cloud_manager/app/res/app_colors/app_colors.dart';
import 'package:i_cloud_manager/app/res/app_routes/routes.dart';
import 'package:i_cloud_manager/app/res/app_text_styles/app_text_styles.dart';

Widget GridViewContainer() {
  return Container(
    width: 150,
    height: 150,
    decoration: BoxDecoration(
        color: AppColors.primarcontainer,
        borderRadius: BorderRadius.circular(10)),
    child: Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Icon(
              Icons.more_vert,
              color: AppColors.icon,
            ),
          ],
        ),
        Image.asset(AppAssets.cloudPng),
        Row(
          children: [
            Container(
              width: 90,
              child: Text(
                'vid32432432432',
                style: AppTextStyles.subheadingStyle12light(),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ),
            Text(
              '.mp4',
              style: AppTextStyles.subheadingStyle12light(),
              maxLines: 1,
            ),
          ],
        ).paddingOnly(top: 5),
      ],
    ).marginSymmetric(horizontal: 10, vertical: 10),
  );
}
