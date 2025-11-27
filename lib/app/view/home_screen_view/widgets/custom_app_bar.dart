import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:i_cloud_manager/app/res/app_assets/app_assets.dart';
import 'package:i_cloud_manager/app/res/app_colors/app_colors.dart';
import 'package:i_cloud_manager/app/res/app_routes/route_name.dart';
import 'package:i_cloud_manager/app/res/app_text_styles/app_text_styles.dart';

Widget CustomAppBar() {
  return TweenAnimationBuilder(
    child: CABWidget(),
    tween: Tween(begin: 0.0, end: 1.0),
    duration: Duration(seconds: 2),
    curve: Curves.linear,
    builder: (context, double tweenValue, child) {
      return Opacity(
        opacity: tweenValue,
        child: Padding(
          padding: EdgeInsets.only(top: tweenValue * 30),
          child: child,
        ),
      );
    },
  );
}

Widget CABWidget() {
  return Container(
    height: 130,
    width: Get.width,
    child: Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset(
              AppAssets.cloudPng,
              width: 70,
              height: 70,
            ).paddingOnly(left: 25),
            InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () {
                Get.toNamed(RouteName.subscriptionScreenView);
              },
              child: Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: AppColors.backgroundGrey),
                  child: Icon(
                    Icons.workspace_premium,
                    color: AppColors.icon,
                  )).paddingOnly(right: 20),
            )
          ],
        ),
        Text(
          'Welcome to \niCloud Manager',
          style: AppTextStyles.customText(
              fontSize: 16, fontWeight: FontWeight.w700),
        ).paddingOnly(left: 30),
      ],
    ),
  );
}
