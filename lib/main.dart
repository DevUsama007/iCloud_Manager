import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:i_cloud_manager/app/res/app_routes/routes.dart';
import 'package:i_cloud_manager/app/view/home_screen_view/home_screen_view.dart';
import 'package:i_cloud_manager/app/view/splash_screen_view/splashScreenView.dart';
import 'package:i_cloud_manager/app/view/subscription_screen_view/subscription_screen_view.dart';

void main() {
  runApp(const ICloudManager());
}

class ICloudManager extends StatelessWidget {
  const ICloudManager({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'iCloud Manager',
      debugShowCheckedModeBanner: false,
      getPages: AppRoutes.appRoutes(),
      home: SplashScreenView(),
    );
  }
}
