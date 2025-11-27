import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:i_cloud_manager/app/customWidgets/customButtonWidget.dart';
import 'package:i_cloud_manager/app/res/app_colors/app_colors.dart';
import 'package:i_cloud_manager/app/res/app_text_styles/app_text_styles.dart';
import 'package:i_cloud_manager/app/view/subscription_screen_view/widgets/planDetail.dart';

Widget SubscriptionPlanTitleWidget(
  String title,
  String subtitle,
  bool isSelected,
  bool showMore,
  VoidCallback ontap,
  VoidCallback onShowMore,
) {
  return AnimatedContainer(
      height: showMore ? 140 : 80,
      duration: Duration(seconds: 1),
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: AppColors.card,
          border: Border.all(
              color: isSelected
                  ? AppColors.border.withOpacity(0.5)
                  : Colors.transparent,
              width: 3)),
      child: InkWell(
        onTap: ontap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: AppTextStyles.headingStyle16(),
                ),
                InkWell(
                  onTap: onShowMore,
                  child: AnimatedRotation(
                    duration: Duration(seconds: 1),
                    turns: showMore ? 0.5 : 0.0,
                    child: Icon(
                      Icons.expand_more,
                      size: 30,
                      color: AppColors.icon,
                    ),
                  ),
                )
              ],
            ),
            AnimatedCrossFade(
                firstChild: planDetail(),
                secondChild: Text(
                  subtitle,
                  style: AppTextStyles.headingStyle14lightpro(),
                ),
                crossFadeState: showMore
                    ? CrossFadeState.showFirst
                    : CrossFadeState.showSecond,
                duration: Duration(seconds: 1)),
          ],
        ),
      )).paddingOnly(bottom: 5);
}
