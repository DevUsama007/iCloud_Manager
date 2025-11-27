import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:i_cloud_manager/app/res/app_assets/app_assets.dart';
import 'package:i_cloud_manager/app/res/app_colors/app_colors.dart';
import 'package:i_cloud_manager/app/res/app_routes/route_name.dart';
import 'package:i_cloud_manager/app/res/app_text_styles/app_text_styles.dart';

class SplashScreenView extends StatefulWidget {
  const SplashScreenView({super.key});

  @override
  State<SplashScreenView> createState() => _SplashScreenViewState();
}

class _SplashScreenViewState extends State<SplashScreenView> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(
      Duration(seconds: 2),
      () {
        Get.toNamed(RouteName.loginScreenView);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundblack,
      body: Container(
        width: Get.width,
        height: Get.height,
        child: SingleChildScrollView(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: 250,
                ),
                Container(
                    width: 180,
                    height: 130,
                    child: SvgPicture.asset(AppAssets.cloudsvg)),
                Text(
                  'iCloud Manager',
                  style: AppTextStyles.headingStyle16(),
                ),
                SizedBox(
                  height: 200,
                ),
                CircularProgressIndicator(
                  color: AppColors.divider,
                ),
                SizedBox(
                  height: 100,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
