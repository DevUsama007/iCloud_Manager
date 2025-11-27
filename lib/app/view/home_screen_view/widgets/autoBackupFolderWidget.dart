import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../res/app_colors/app_colors.dart';
import '../../../res/app_text_styles/app_text_styles.dart';

Widget AutoBackupFolderWidget(
  VoidCallback ontap,
  String foldername
){
  return InkWell(
    onTap: ontap,
    child: Container(
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: Colors.black.withOpacity(0.4)),
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.folder,
                                          color: AppColors.icon.withOpacity(0.4),
                                        ),
                                        SizedBox(
                                          width: 3,
                                        ),
                                        Text(
                                          foldername,
                                          style: AppTextStyles.customText(
                                              color: AppColors.secondaryText
                                                  .withOpacity(0.4)),
                                        ),
                                      ],
                                    ).paddingSymmetric(
                                        horizontal: 5, vertical: 2),
                                  ).paddingSymmetric(horizontal: 5, vertical: 5),
  );
}