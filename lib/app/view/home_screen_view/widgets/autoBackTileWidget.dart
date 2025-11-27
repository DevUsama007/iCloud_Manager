import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:i_cloud_manager/app/res/app_colors/app_colors.dart';
import 'package:i_cloud_manager/app/res/app_routes/route_name.dart';
import 'package:i_cloud_manager/app/res/app_text_styles/app_text_styles.dart';

Widget AutoBackupTileWidget() {
  return Container(
    decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.black.withOpacity(0.4)),
    child: ListTile(
      leading: Icon(
        Icons.backup,
        color: AppColors.icon,
      ),
      title: Text(
        'Auto-backup folders',
        style: AppTextStyles.customText(
            fontSize: 14, color: AppColors.secondaryText),
      ),
      subtitle: Text(
        '4 folders configured',
        style: AppTextStyles.customText(
            fontSize: 12, color: AppColors.secondaryText.withOpacity(0.4)),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios,
        size: 20,
        color: AppColors.icon,
      ),
      onTap: () => Get.toNamed(RouteName.backUpSettingScreenView),
    ),
  );
}
