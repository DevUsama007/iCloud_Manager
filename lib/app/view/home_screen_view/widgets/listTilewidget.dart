import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:i_cloud_manager/app/res/app_assets/app_assets.dart';
import 'package:i_cloud_manager/app/res/app_colors/app_colors.dart';
import 'package:i_cloud_manager/app/res/app_text_styles/app_text_styles.dart';

Widget ListTileWidget() {
  return Container(
    margin: EdgeInsets.symmetric(vertical: 3),
    width: Get.width,
    decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: AppColors.primarcontainer),
    child: ListTile(
      title: Row(
        children: [
          Container(
            width: Get.width * 0.4,
            child: Text(
              maxLines: 1,
              'video0000099999999',
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.subheadingStyle12light(),
            ),
          ),
          Text(
            '.mp4',
            style: AppTextStyles.subheadingStyle12light(),
          ),
        ],
      ),
      leading: Image.asset(
        AppAssets.cloudPng,
        width: 40,
        height: 40,
      ),
      trailing: Icon(
        Icons.more_vert,
        color: AppColors.icon,
      ),
    ),
  );
}
